#include <stdlib.h>
#include <stdio.h>

int main(){
    printf("Avant :\n");
    system("ls -1A ~ | wc -l" );
    printf("Après :\n");
    system("sleep 5");
    return EXIT_SUCCESS;
}