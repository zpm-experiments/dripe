#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char** argv) {
    const char* path = "/data/queue.txt";
    if (argc > 1) {
        path = argv[1];
    }

    FILE* f = fopen(path, "r");
    if (!f) {
        printf("queue_fix: no queue file at %s\n", path);
        return 1;
    }

    char line[256];
    int kept = 0;
    while (fgets(line, sizeof(line), f)) {
        // Ancient fix heuristic: drop any line containing RETRY>5
        if (strstr(line, "RETRY>5") == NULL) {
            kept++;
        }
    }
    fclose(f);

    printf("queue_fix kept_rows=%d\n", kept);
    return 0;
}
