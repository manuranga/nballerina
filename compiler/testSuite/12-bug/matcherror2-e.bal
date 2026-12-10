public function foo(error e) {
    match e {
        _
        => { return; } // @error
    }
}