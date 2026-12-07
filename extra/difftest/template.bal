import ballerina/crypto;
import ballerina/file;
import ballerina/io;
import ballerina/lang.regexp;
import ballerina/os;

// A generator: Ballerina source with holes written `${name}`, after a header of comment lines of the form
// `// name: alternative`, simplest first. `name?:` gives a hole whose simplest alternative is empty.
// `${n}` stands for a number that keeps the names of a case distinct from those of the cases run with it.
type Template readonly & record {|
    // `name@hash`, from the name of the file and its content
    string id;
    Hole[] holes;
    // The source is texts[0], then for each i the hole named uses[i] and texts[i + 1]
    string[] texts;
    string[] uses;
|};

type Hole readonly & record {|
    string name;
    string[] alternatives;
|};

const NUMBER_HOLE = "n";

function readTemplate(string path) returns Template|error {
    string content = check io:fileReadString(path);
    string[] lines = re `\n`.split(content);
    map<string[]> alternatives = {};
    int i = 0;
    while i < lines.length() && lines[i].startsWith("//") {
        int? colon = lines[i].indexOf(": ");
        if colon != () && re `// [a-z]\w*\??`.isFullMatch(lines[i].substring(0, colon)) {
            boolean optional = lines[i][colon - 1] == "?";
            string name = lines[i].substring(3, optional ? colon - 1 : colon);
            if !alternatives.hasKey(name) {
                alternatives[name] = optional ? [""] : [];
            }
            alternatives.get(name).push(lines[i].substring(colon + 2));
        }
        i += 1;
    }
    string file = path.substring((path.lastIndexOf("/") ?: -1) + 1, path.length() - ".balg".length());
    Template t = template(string `${re `@.*`.replace(file, "")}@${hash(content)}`,
                          from var [name, alts] in alternatives.entries() select { name, alternatives: alts.cloneReadOnly() },
                          lines.slice(i));
    foreach string name in [...t.uses, ...alternatives.keys()] {
        if name != NUMBER_HOLE && (t.uses.indexOf(name) == () || !alternatives.hasKey(name)) {
            return error(string `${path}: hole ${name} must have alternatives and be used`);
        }
    }
    if !"".'join(...t.texts).includes("function case") || t.uses.indexOf(NUMBER_HOLE) == () {
        return error(string `${path}: must define ${"function case${n}()"}`);
    }
    return t;
}

function template(string id, Hole[] holes, string[] lines) returns Template {
    string body = "\n".'join(...lines);
    regexp:RegExp hole = re `\$\{\w+\}`;
    string[] uses = from regexp:Span s in hole.findAll(body) select s.substring().substring(2, s.endIndex - s.startIndex - 1);
    return { id, holes: holes.cloneReadOnly(), texts: hole.split(body).cloneReadOnly(), uses: uses.cloneReadOnly() };
}

function hash(string s) returns string => crypto:hashMd5(s.toBytes()).toBase16().substring(0, 8);

type Pick "product"|"random";

// Count choices from the product of the alternatives: the first ones, with the last hole varying fastest, or random ones.
function picks(Template t, Pick kind, int seed, int count) returns int[][] {
    int[] sizes = from Hole h in t.holes select h.alternatives.length();
    int size = sizes.reduce(function(int x, int y) returns int => x * y, 1);
    int[] indices = from int i in 0 ..< int:min(count, size) select i;
    if kind == "random" && count < size {
        Rng rng = { state: seed == 0 ? 1 : seed };
        indices = [];
        while indices.length() < count {
            int i = random(rng, size);
            if indices.indexOf(i) == () {
                indices.push(i);
            }
        }
    }
    return from int i in indices select choices(sizes, i);
}

function choices(int[] sizes, int index) returns int[] {
    int[] choices = [];
    int rest = index;
    foreach int size in sizes.reverse() {
        choices.unshift(rest % size);
        rest /= size;
    }
    return choices;
}

type Rng record {|
    int state;
|};

// Returns a number in [0, n), from xorshift64.
function random(Rng rng, int n) returns int {
    int x = rng.state;
    x ^= x << 13;
    x ^= x >>> 7;
    x ^= x << 17;
    rng.state = x;
    return (x >>> 1) % n;
}

// The source of the template with an alternative chosen for each hole.
type Case readonly & record {|
    // The template's id, `:`, and the index of the alternative chosen for each hole, separated by `.`;
    // a transformed case has the id of its original, `/`, and the names of the transforms
    string id;
    int n;
    // Defines function case<n>
    string text;
    // For a transformed case, what the transforms preserve of whether the original is accepted
    Acceptance? acceptance = ();
|};

// As printed by `grammar transform`
type Acceptance "->"|"<-"|"none";

// Returns the case of each of the choices, and those that each of the transforms makes of them.
// Uses dir for the files of `grammar transform`.
function templateCases(string dir, Template t, int[][] picks, string[] transforms) returns Case[]|error {
    Case[] cases = [];
    future<Case[]|error>[] transformed = [];
    foreach string transform in ["", ...transforms] {
        Case[] made = from int i in 0 ..< picks.length()
                      let int n = cases.length() + transformed.length() * picks.length() + i
                      select { id: caseId(t, picks[i], transform), n, text: instantiate(t, picks[i], n.toString()) };
        if transform == "" {
            cases = made;
        }
        else {
            future<Case[]|error> f = start transformCases(string `${dir}/${transform}`, transform, made);
            transformed.push(f);
        }
    }
    foreach var f in transformed {
        Case[] made = check wait f;
        cases.push(...made);
    }
    return cases;
}

function caseId(Template t, int[] choices, string transform) returns string {
    return string `${t.id}:${".".'join(...from int c in choices select c.toString())}${transform == "" ? "" : "/" + transform}`;
}

// Splits the id of a case into the choices and the transforms.
function caseChoices(string id) returns [int[], string]|error {
    string[] parts = re `[:/]`.split(id);
    return [from string c in re `\.`.split(parts[1]) where c != "" select check int:fromString(c), parts.length() > 2 ? parts[2] : ""];
}

function instantiate(Template t, int[] choices, string n) returns string {
    map<string> filling = { [NUMBER_HOLE]: n };
    foreach int i in 0 ..< choices.length() {
        filling[t.holes[i].name] = t.holes[i].alternatives[choices[i]];
    }
    return "".'join(t.texts[0], ...from int i in 0 ..< t.uses.length() select filling.get(t.uses[i]) + t.texts[i + 1]);
}

// Returns the cases that the transforms, separated by `+`, apply to, transformed by `grammar transform`,
// which needs JAVA, GRAMMAR_JAR and SUBSET in the environment.
function transformCases(string dir, string transform, Case[] cases) returns Case[]|error {
    check file:createDir(dir + "/original", file:RECURSIVE);
    string[] files = from Case c in cases select string `${dir}/original/${c.n}.bal`;
    foreach int i in 0 ..< cases.length() {
        check io:fileWriteString(files[i], cases[i].text);
    }
    os:Process p = check os:exec({ value: os:getEnv("JAVA"), arguments: ["-jar", os:getEnv("GRAMMAR_JAR"), "transform", os:getEnv("SUBSET"), transform, dir, ...files] });
    if check p.waitForExit() != 0 {
        return error(string `transform ${transform}: ${check string:fromBytes(check p.output(io:stderr))}`);
    }
    // JBUG the compiler crashes on p.output() here: its defaulted argument must be given
    Acceptance acceptance = check (check string:fromBytes(check p.output(io:stdout))).trim().ensureType();
    Case[] result = [];
    foreach Case c in cases {
        string path = string `${dir}/${c.n}.bal`;
        if check file:test(path, file:EXISTS) {
            result.push({ id: c.id, n: c.n, text: check io:fileReadString(path), acceptance });
        }
    }
    return result;
}

const LABEL = "@case ";
const IMPORTS = "import ballerina/io;\n";

// Returns a program that runs each case after printing its label, and the line at which each case starts.
function pack(Case[] cases) returns [string, int[]] {
    string program = IMPORTS + "\npublic function main() {\n";
    foreach Case c in cases {
        program += string `    io:println("${LABEL}${c.n}");${"\n"}    case${c.n}();${"\n"}`;
    }
    program += "}\n\n";
    int[] starts = [];
    foreach Case c in cases {
        starts.push(re `\n`.split(program).length());
        program += c.text + "\n";
    }
    return [program, starts];
}
