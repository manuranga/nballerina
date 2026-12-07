import ballerina/time;
import ballerina/test;

@test:Config
function testRandomReproducibility() {
    time:Utc time = time:utcNow();
    Random r1 = new(time[0]);
    Random r2 = new(time[0]);
    foreach int i in 0...10000000 {
        test:assertEquals(r1.nextRange(200), r2.nextRange(200));
    }
}

// Seed 0 gives the state 0, whose next state is the addend, for which next() returns 0
@test:Config
function testRandPropertyZero() {
    Random r = new(0);
    test:assertEquals(r.next(), 0);
}
