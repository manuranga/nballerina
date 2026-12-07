// Answers each line of the file named by the argument, a command of the SSTT REPL, with one line
require("../third-party/sstt/sstt.js");
const lines = require("fs").readFileSync(process.argv[2], "utf8").split("\n").filter(l => l != "");
(function answer() {
    if (globalThis.sstt === undefined) {
        setImmediate(answer);
        return;
    }
    for (const line of lines) {
        const out = globalThis.sstt.send(line);
        console.log(out == null ? "incomplete" : String(out).trim().replace(/\s+/g, " "));
    }
})();
