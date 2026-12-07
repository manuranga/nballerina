public function main() {
    error? e = error("failed"); // @panic failed
    checkpanic e;
}
