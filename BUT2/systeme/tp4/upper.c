#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>

int main(void)
{
    int tube = open("mon_tube", O_RDONLY);
    if (tube == -1) {
        perror("open");
        return 1;
    }

    char c;
    ssize_t resultat;
    while ((resultat = read(tube, &c, 1)) > 0) {
        if (c >= 'a' && c <= 'z') {
            c = c - 'a' + 'A';
        }
        if (write(STDOUT_FILENO, &c, 1) == -1) {
            perror("write");
            close(tube);
            return 1;
        }
    }

    if (resultat == -1) {
        perror("read");
        close(tube);
        return 1;
    }
    close(tube);
    return 0;
}
