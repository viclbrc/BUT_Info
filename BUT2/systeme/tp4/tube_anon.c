#include <stdio.h>
#include <sys/types.h>
#include <unistd.h>

int main(void)
{
    int fd[2];
    if (pipe(fd) == -1) {
        perror("pipe");
        return 1;
    }

    pid_t pid = fork();
    if (pid == -1) {
        perror("fork");
        return 1;
    }

    if (pid == 0) {
        close(fd[1]);
        char buffer[100];
        ssize_t taille;
        while ((taille = read(fd[0], buffer, sizeof(buffer))) > 0) {
            write(STDOUT_FILENO, buffer, taille);
        }
        close(fd[0]);
    } else {
        close(fd[0]);
        char message[] = "Bonjour du père !\n";
        write(fd[1], message, sizeof(message) - 1);
        close(fd[1]);
    }

    return 0;
}
