#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>


int main() {
    char c = 'a';

    if ((c >= 'a') && (c <= 'z')) {
        c = c - 'a' + 'A';
    }
}