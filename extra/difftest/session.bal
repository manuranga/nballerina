import ballerina/file;
import ballerina/io;

// A session is a directory with a log and the generators that it ran.
// Each command that does something appends its result to the log as a line of JSON.
type Session readonly & record {|
    string name;
    string dir;
    Logged[] entries;
|};

type Common record {|
    string time = "";
    // Command that gives the result again
    string replay = "";
|};

type StartEntry record {|
    *Common;
    "start" cmd = "start";
    string session;
    string goal;
|};

type NoteEntry record {|
    *Common;
    "note" cmd = "note";
    string text;
    // Whether the note says what to do next
    boolean next;
|};

type HypEntry record {|
    *Common;
    "hyp" cmd = "hyp";
    string id;
    "open"|"closed" state;
    string text;
|};

type RunEntry record {|
    *Common;
    "run" cmd = "run";
    string id;
    string generator;
    Pick pick;
    int seed;
    int count;
    string[] transforms;
    // Cases run, including transformed ones, and how many of them are in no group
    int cases;
    int ok;
    int seconds;
    Group[] groups;
|};

type ShrinkEntry record {|
    *Common;
    "shrink" cmd = "shrink";
    string group;
    // The case with the simplest choices, the generator left of it after deleting lines, and what that shows
    string shrunk;
    string[] lines;
    Exhibit[] exhibits;
    int seconds;
|};

type RecordEntry record {|
    *Common;
    "record" cmd = "record";
    string group;
    // The finding and its directory, or "" if the group is a known bug
    string id = "";
    string dir = "";
    string known = "";
|};

type KnownEntry record {|
    *Common;
    "known" cmd = "known";
    KnownCheck[] checks;
|};

type KnownCheck record {|
    string ref;
    string signature;
    // After a recheck
    "reproduces"|"does not reproduce"|"" state;
|};

type Logged StartEntry|NoteEntry|HypEntry|RunEntry|ShrinkEntry|RecordEntry|KnownEntry;

type ShowEntry record {|
    *Common;
    "show" cmd = "show";
    Group group;
    HoleCount[] holes;
|};

// Of the cases run with an alternative of a hole, how many are in the group.
type HoleCount record {|
    string generator;
    string hole;
    string alternative;
    int inGroup = 0;
    int run = 0;
|};

type StatusEntry record {|
    *Common;
    "status" cmd = "status";
    Logged[] entries;
|};

type Entry Logged|ShowEntry|StatusEntry;

const CURRENT = "current";

function readSession(string guided) returns Session|error {
    if !check file:test(string `${guided}/${CURRENT}`, file:EXISTS) {
        return error("no session: use gt start NAME GOAL");
    }
    string name = (check io:fileReadString(string `${guided}/${CURRENT}`)).trim();
    string dir = string `${guided}/sessions/${name}`;
    Logged[] entries = from string line in check io:fileReadLines(dir + "/log.jsonl")
                       select check (check line.fromJsonString()).fromJsonWithType();
    return { name, dir, entries: entries.cloneReadOnly() };
}

// The groups of the session by signature, each with its cases from every run.
function sessionGroups(Logged[] entries) returns map<Group> {
    map<Group> groups = {};
    foreach Logged e in entries {
        if e is RunEntry {
            foreach Group g in e.groups {
                string[] earlier = groups[g.signature]?.cases ?: [];
                string[] cases = [...earlier, ...g.cases.filter(id => earlier.indexOf(id) == ())];
                groups[g.signature] = { id: g.id, signature: g.signature, cases, known: g.known, fresh: false };
            }
        }
    }
    return groups;
}

// Returns the group with the id, or with the case with the id.
function sessionGroup(Session s, string id) returns Group|error {
    Group[] found = sessionGroups(s.entries).filter(g => g.id == id || g.cases.indexOf(id) != ()).toArray();
    return found.length() == 1 ? found[0] : error(string `no group or case ${id}`);
}

function secondsUsed(Logged[] entries) returns int {
    return int:sum(...from Logged e in entries select e is RunEntry|ShrinkEntry ? e.seconds : 0);
}

function render(Entry e) returns string[] {
    if e is StartEntry {
        return [string `session ${e.session}: ${e.goal}`];
    }
    else if e is NoteEntry {
        return [string `${e.next ? "next" : "note"}: ${e.text}`];
    }
    else if e is HypEntry {
        return [string `${e.id} ${e.state}: ${e.text}`];
    }
    else if e is RunEntry {
        Group[] findings = e.groups.filter(g => !g.signature.startsWith(REJECTED));
        Group[] rejected = e.groups.filter(g => g.signature.startsWith(REJECTED));
        int n = int:sum(...from Group g in rejected select g.cases.length());
        return [
            string `${e.id} ${e.generator}: ${e.cases} cases in ${e.seconds}s: ${e.ok} ok, ${e.cases - e.ok - n} in findings, ${n} rejected`,
            ...from Group g in [...findings, ...rejected] from string line in groupLines(g) select line
        ];
    }
    else if e is ShrinkEntry {
        return [
            string `${e.group} shrunk to ${e.shrunk} and ${e.lines.length()} lines in ${e.seconds}s`,
            ...from Exhibit x in e.exhibits from string line in exhibitLines(x) select line
        ];
    }
    else if e is RecordEntry {
        return [e.id == "" ? string `${e.group} is known bug ${e.known}: not recorded` : string `${e.id} ${e.group} recorded in ${e.dir}; edit issue.md there`];
    }
    else if e is KnownEntry {
        return from KnownCheck c in e.checks select string `${c.ref} ${c.state == "" ? c.signature : c.state}`;
    }
    else if e is ShowEntry {
        return [
            ...groupLines(e.group),
            ...from string id in e.group.cases select "    " + id,
            ...from HoleCount h in e.holes
               select string `    ${h.hole}: ${h.inGroup}/${h.run} ${h.alternative}${h.inGroup == 0 ? "  <- never" : h.inGroup == h.run ? "  <- always" : ""}`
        ];
    }
    return statusLines(e.entries);
}

// The id, verdict, size and an example first; then the outcomes that the verdict is about.
function groupLines(Group g) returns string[] {
    string[] parts = re ` \| `.split(g.signature);
    string known = g.known == "" ? (g.fresh && parts[0] != REJECTED ? ", new" : "") : string `, known${g.known.endsWith("?") ? "?" : ""} ${re `\?$`.replace(g.known, "")}`;
    return [
        string `${g.id} ${parts[0]}: ${g.cases.length()} cases${known}, e.g. ${g.cases[0]}`,
        ...from string part in parts.slice(1) select "    " + part
    ];
}

// A summary for a reader who has not seen the session: what it is for, what was tried, what was found,
// and what to do next.
function statusLines(Logged[] entries) returns string[] {
    string[] head = [];
    map<[string, string]> hyps = {};
    string[] runs = [];
    string[] notes = [];
    map<string[]> done = {};
    foreach Logged e in entries {
        if e is StartEntry {
            head = [...render(e), string `started ${e.time}; ${secondsUsed(entries)}s of machine time used`];
        }
        else if e is HypEntry {
            [string, string]? old = hyps[e.id];
            hyps[e.id] = [e.state, old == () ? e.text : string `${old[1]}; ${e.text}`];
        }
        else if e is RunEntry {
            runs.push(" ".'join("    " + render(e)[0], ...from Group g in e.groups select g.id));
        }
        else if e is NoteEntry {
            notes.push("    " + render(e)[0]);
        }
        else if e is ShrinkEntry|RecordEntry {
            done[e.group] = [...done[e.group] ?: [], "    " + render(e)[0]];
        }
    }
    Group[] groups = sessionGroups(entries).toArray();
    return [
        ...head,
        "hypotheses:",
        ...from string id in hyps.keys() let var [state, text] = hyps.get(id) select string `    ${id} ${state}: ${text}`,
        "runs:",
        ...runs,
        "groups:",
        ...from Group g in groups from string line in [...groupLines(g), ...done[g.id] ?: []] select "    " + line,
        "notes:",
        ...notes
    ];
}
