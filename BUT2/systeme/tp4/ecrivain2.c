#define _POSIX_C_SOURCE 200809L

#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

static void attrape_sigpipe(int signal)
{
    static const char message[] = "SIGPIPE reçu\n";
    (void) signal;
    write(STDERR_FILENO, message, sizeof(message) - 1);
}

int main(int argc, char *argv[])
{
    struct sigaction action = {0};
    action.sa_handler = attrape_sigpipe;
    sigemptyset(&action.sa_mask);
    if (sigaction(SIGPIPE, &action, NULL) == -1) {
        perror("sigaction");
        return 1;
    }

    int tube = open("mon_tube", O_WRONLY);
    if (tube == -1) {
        perror("open");
        return 1;
    }

    for (int i = 1; i < argc; i++) {
        sleep(1);
        errno = 0;
        ssize_t resultat = write(tube, argv[i], strlen(argv[i]));
        printf("write() = %zd, errno = %d\n", resultat, errno);
        perror("write");
    }

    close(tube);
    return 0;
}
