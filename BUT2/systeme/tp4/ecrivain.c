#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

int main(int argc, char *argv[])
{
    int tube = open("mon_tube", O_WRONLY);
    if (tube == -1) {
        perror("open");
        return 1;
    }

    for (int i = 1; i < argc; i++) {
        if (write(tube, argv[i], strlen(argv[i])) == -1) {
            perror("write");
            close(tube);
            return 1;
        }
    }

    close(tube);
    return 0;
}
