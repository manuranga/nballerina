# JBUG jBallerina's semtype Env.typeAtom reuses atom indices after a GC, giving spurious type errors; a GC that never collects avoids it
export JAVA_OPTS += -XX:+UnlockExperimentalVMOptions -XX:+UseEpsilonGC -Xmx12g
