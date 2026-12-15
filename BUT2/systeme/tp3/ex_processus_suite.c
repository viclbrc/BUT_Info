#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main(void)
{
    pid_t pid = fork();

    if (pid == -1) {
        perror("fork");
        return EXIT_FAILURE;
    }

    if (pid == 0) {
        execl("/usr/bin/xeyes", "xeyes", (char *)NULL);
        perror("execl");
        return EXIT_FAILURE;
    }

    for (int passage = 1; ; passage++) {
        printf("Passage num %d\n", passage);
        fflush(stdout);
        sleep(60);
    }

    return EXIT_SUCCESS;
}