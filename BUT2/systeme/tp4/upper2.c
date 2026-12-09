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

    close(tube);
    return 0;
}
