#include <sys/types.h>
#include <stdlib.h>
#include <unistd.h>
#include <stdio.h>

int main(){
    pid_t pid;
    int val = 10;

    printf("Avant fork(), je suis PID %d", getpid());
    printf(" et val = %d\n", val);
    pid = fork();
    if (pid == 0) {
        //sleep(1);
        printf("Je suis le fils, mon PID est %d et mon père a le PID %d\n", getpid(), getppid());
        printf("Chez le fils, val = %d\n", val);
        val = 20;
    } else {
        printf("Je suis le père, mon PID est %d et je viens de créer un fils de PID %d\n", getpid(), pid);
        for (int i = 1; i <= 300; i++) {
            printf("Passage %d\n", i);
            sleep(1);
        }
        printf("Chez le père, val = %d\n", val);
        //wait(NULL);
    }
    printf("Je suis PID %d et val = %d\n", getpid(), val);
    return EXIT_SUCCESS;
}