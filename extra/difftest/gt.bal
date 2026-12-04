import ballerina/file;
import ballerina/io;
import ballerina/jballerina.java;
import ballerina/os;
import ballerina/time;

// Guided testing: a driver, an agent or a person, chooses what to generate and reads the results;
// the verdicts are mechanical. See README.md.
const GT_USAGE = "usage: gt [--json] start NAME GOAL... | status | note [--next] TEXT... | hyp add TEXT... | hyp update|close ID TEXT..."
    + " | run GENERATOR [--pick product|random] [--seed N] [--count N] [--meta all|none|T[+T...][,...]] [--budget MINUTES]"
    + " | show GROUP [--holes] | shrink GROUP|CASE | record GROUP | known [recheck]";

final readonly & map<string> optionDefaults = { "--pick": "product", "--seed": "", "--count": "100", "--meta": "all", "--budget": "30" };
final readonly & string[] flags = ["--json", "--next", "--holes"];
final readonly & string[] allTransforms = ["split-or", "split-and", "value-cond", "cond-value"];

// Generators are in GENERATOR_DIR; sessions, findings and more known bugs are in the directory GUIDED_DIR
// of the environment; what a run leaves is in RAW_DIR.
const GENERATOR_DIR = "gen";
const KNOWN_DIR = "known";
const RAW_DIR = "../../build/difftest/guided";

// Returns the exit status: 0 if there is nothing new, 1 if a run has a new group that is a finding
// or a known bug does not reproduce, 2 if the command failed.
function gt(string[] args) returns int {
    boolean|error news = execute(args);
    if news is error {
        io:fprintln(io:stderr, "error: " + news.message());
        return 2;
    }
    return news ? 1 : 0;
}

function execute(string[] args) returns boolean|error {
    var [words, options] = check parseArgs(args);
    string guided = os:getEnv("GUIDED_DIR");
    Entry e = check command(guided, words, options);
    e.time = time:utcToString(time:utcNow());
    e.replay = e.replay == "" ? " ".'join("gt", ...from string arg in args select arg.includes(" ") ? string `'${arg}'` : arg) : e.replay;
    if e is Logged {
        string session = (check io:fileReadString(string `${guided}/${CURRENT}`)).trim();
        check io:fileWriteString(string `${guided}/sessions/${session}/log.jsonl`, e.toJsonString() + "\n", io:APPEND);
    }
    io:println(options.hasKey("--json") ? e.toJsonString() : "\n".'join(...[...render(e), "replay: " + e.replay]));
    return (e is RunEntry && e.groups.some(g => g.fresh && isFinding(g)))
           || (e is KnownEntry && e.checks.some(c => c.state == "does not reproduce"));
}

function exit(int status) = @java:Method { 'class: "java.lang.System" } external;

function parseArgs(string[] args) returns [string[], map<string>]|error {
    string[] words = [];
    map<string> options = { ...optionDefaults };
    int i = 0;
    while i < args.length() {
        string arg = args[i];
        i += 1;
        if flags.indexOf(arg) != () {
            options[arg] = "";
        }
        else if !arg.startsWith("--") {
            words.push(arg);
        }
        else if optionDefaults.hasKey(arg) && i < args.length() {
            options[arg] = args[i];
            i += 1;
        }
        else {
            return error(GT_USAGE);
        }
    }
    return [words, options];
}

function command(string guided, string[] words, map<string> options) returns Entry|error {
    match words {
        ["start", var name, ...var goal] => {
            string dir = string `${guided}/sessions/${name}`;
            if check file:test(dir, file:EXISTS) {
                return error(string `session ${name} exists`);
            }
            check file:createDir(dir + "/gen", file:RECURSIVE);
            check io:fileWriteString(string `${guided}/${CURRENT}`, name);
            return <StartEntry>{ session: name, goal: " ".'join(...goal) };
        }
    }
    Session s = check readSession(guided);
    match words {
        ["status"] => {
            return <StatusEntry>{ entries: s.entries };
        }
        ["note", ...var text] => {
            return <NoteEntry>{ text: " ".'join(...text), next: options.hasKey("--next") };
        }
        ["hyp", "add", ...var text] => {
            return hypEntry(s, "open", "", " ".'join(...text));
        }
        ["hyp", var change, var id, ...var text] if change == "update" || change == "close" => {
            return hypEntry(s, change == "close" ? "closed" : "open", id, " ".'join(...text));
        }
        ["run", var generator] => {
            return runGenerator(guided, s, generator, options);
        }
        ["show", var id] => {
            Group g = check sessionGroup(s, id);
            return <ShowEntry>{ group: g, holes: options.hasKey("--holes") ? check holeCounts(s, g) : [] };
        }
        ["shrink", var id] => {
            Group g = check sessionGroup(s, id);
            string case = id == g.id ? g.cases[0] : id;
            time:Utc began = time:utcNow();
            string dir = string `${RAW_DIR}/${s.name}/shrink`;
            var [shrunk, lines] = check shrinkCase(dir, check sessionTemplate(s, case), case, g.signature);
            Exhibit[] shown = check exhibits(dir, lines, (check caseChoices(shrunk))[1]);
            return <ShrinkEntry>{ group: g.id, shrunk, lines, exhibits: shown, seconds: secondsSince(began) };
        }
        ["record", var id] => {
            return recordGroup(guided, s, check sessionGroup(s, id), check readKnown(guided));
        }
        ["known"]|["known", "recheck"] => {
            return recheckKnown(check readKnown(guided), words.length() == 2 ? string `${RAW_DIR}/${s.name}/known` : ());
        }
    }
    return error(GT_USAGE);
}

// Adds a hypothesis if id is "", and otherwise changes the one with the id.
function hypEntry(Session s, "open"|"closed" state, string id, string text) returns HypEntry|error {
    map<true> ids = map from Logged e in s.entries where e is HypEntry select [e.id, true];
    if id != "" && !ids.hasKey(id) {
        return error(string `no hypothesis ${id}`);
    }
    return { id: id == "" ? string `H${ids.length() + 1}` : id, state, text };
}

function secondsSince(time:Utc began) returns int => <int>time:utcDiffSeconds(time:utcNow(), began);

// The generator of the name in GENERATOR_DIR, of which the session keeps a copy; or, for the id of
// a generator or a case, the copy.
function sessionTemplate(Session s, string name) returns Template|error {
    if name.includes("@") {
        return readTemplate(string `${s.dir}/gen/${re `:.*`.replace(name, "")}.balg`);
    }
    string path = string `${GENERATOR_DIR}/${name}.balg`;
    Template t = check readTemplate(path);
    check file:copy(path, string `${s.dir}/gen/${t.id}.balg`, file:REPLACE_EXISTING);
    return t;
}

function runGenerator(string guided, Session s, string generator, map<string> options) returns RunEntry|error {
    if secondsUsed(s.entries) >= 60 * check int:fromString(options.get("--budget")) {
        return error(string `the session has used its ${options.get("--budget")} minutes of machine time; start another, or raise --budget`);
    }
    Template t = check sessionTemplate(s, generator);
    Pick pick = check options.get("--pick").ensureType();
    time:Utc began = time:utcNow();
    int seed = options.get("--seed") == "" ? began[0] : check int:fromString(options.get("--seed"));
    int count = check int:fromString(options.get("--count"));
    string meta = options.get("--meta");
    string[] transforms = meta == "all" ? allTransforms : (meta == "none" ? [] : re `,`.split(meta));
    string id = string `R${s.entries.filter(e => e is RunEntry).length() + 1}`;
    string dir = string `${RAW_DIR}/${s.name}/${id}`;
    check freshDir(dir);
    Case[] cases = check templateCases(dir, t, picks(t, pick, seed, count), transforms);
    Group[] groups = check groupCases(sessionGroups(s.entries), cases, check runCases(dir, cases), check readKnown(guided));
    return {
        id, generator: t.id, pick, seed, count, transforms, groups,
        cases: cases.length(),
        ok: cases.length() - int:sum(...from Group g in groups select g.cases.length()),
        seconds: secondsSince(began),
        replay: string `gt run ${t.id} --pick ${pick} --seed ${seed} --count ${count} --meta ${meta}`
    };
}

// For each alternative of each hole of the generators of the group, counts the choices run in the session with it,
// and those of them that have a case in the group.
function holeCounts(Session s, Group g) returns HoleCount[]|error {
    map<HoleCount> counts = {};
    foreach Logged e in s.entries {
        string generator = e is RunEntry ? e.generator : "";
        if e is RunEntry && g.cases.some(id => id.startsWith(generator + ":")) {
            Template t = check sessionTemplate(s, generator);
            foreach int[] choices in picks(t, e.pick, e.seed, e.count) {
                string id = caseId(t, choices, "");
                boolean inGroup = g.cases.some(x => x == id || x.startsWith(id + "/"));
                foreach int i in 0 ..< choices.length() {
                    string key = string `${t.id} ${i} ${choices[i]}`;
                    HoleCount h = counts[key] ?: { generator: t.id, hole: t.holes[i].name, alternative: t.holes[i].alternatives[choices[i]] };
                    h.run += 1;
                    h.inGroup += inGroup ? 1 : 0;
                    counts[key] = h;
                }
            }
        }
    }
    return from var [_, h] in counts.entries() order by h.generator, h.hole select h;
}

function readKnown(string guided) returns Known[]|error {
    Known[] known = [];
    foreach string dir in [KNOWN_DIR, string `${guided}/${KNOWN_DIR}`] {
        string path = dir + "/known.json";
        if check file:test(path, file:EXISTS) {
            Known[] list = check (check io:fileReadJson(path)).fromJsonWithType();
            known.push(...from Known k in list select <Known>{ ref: k.ref, signature: k.signature, constructs: k.constructs, repro: string `${dir}/${k.repro}`, transforms: k.transforms });
        }
    }
    return known;
}

// Lists the known bugs; if dir is given, runs the generator of each there to see whether the bug still shows.
function recheckKnown(Known[] known, string? dir) returns KnownEntry|error {
    KnownCheck[] checks = [];
    foreach Known k in known {
        KnownCheck c = { ref: k.ref, signature: k.signature, state: "" };
        if dir != () {
            check freshDir(dir);
            Template t = check readTemplate(k.repro);
            Case[] cases = check templateCases(dir, t, picks(t, "product", 0, BATCH_SIZE), k.transforms == "" ? [] : [k.transforms]);
            Group[] groups = check groupCases({}, cases, check runCases(dir, cases), [k]);
            c.state = groups.some(g => g.known == k.ref) ? "reproduces" : "does not reproduce";
        }
        checks.push(c);
    }
    return { checks };
}
