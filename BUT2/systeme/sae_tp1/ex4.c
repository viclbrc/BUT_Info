#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>
#include <unistd.h>
#include <string.h>

int main(void)
{
    int sock;
    int ret;
    int size;
    int cnx;
    ssize_t nb_lus;
    ssize_t nb_ecrits;
    char texte[1024];
    char reponse[1024];
    int nombre_ping = 0;
    int nombre1;
    int nombre2;
    int resultat;
    struct sockaddr_in conn_addr;
    struct sockaddr_in addr;

    printf("Création du socket...\n");
    sock = socket(AF_INET, SOCK_STREAM, 0);
    printf("socket() retourne %d.\n", sock);
    if (sock == -1) {
        perror("socket");
        exit(EXIT_FAILURE);
    }

    int opt = 1;
    printf("Configuration pour éviter les erreurs de 'Address already in use'...\n");
    if (setsockopt(sock, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt)) < 0) {
        perror("setsockopt");
        exit(EXIT_FAILURE);
    }
    printf("setsockopt() a réussi.\n");

    addr.sin_addr.s_addr = inet_addr("127.0.0.1");
    addr.sin_family = AF_INET;
    addr.sin_port = htons(8080);

    printf("Association du socket à 127.0.0.1:8080...\n");
    ret = bind(sock, (struct sockaddr *)&addr, sizeof(addr));
    printf("bind() retourne %d.\n", ret);
    if (ret == -1) {
        perror("bind");
        exit(EXIT_FAILURE);
    }

    printf("Mise en écoute...\n");
    ret = listen(sock, 1);
    printf("listen() retourne %d.\n", ret);
    if (ret == -1) {
        perror("listen");
        exit(EXIT_FAILURE);
    }

    printf("En attente d'une connexion sur 127.0.0.1:8080...\n");
    size = sizeof(conn_addr);
    cnx = accept(sock, (struct sockaddr *)&conn_addr, (socklen_t *)&size);
    printf("accept() retourne %d.\n", cnx);
    if (cnx == -1) {
        perror("accept");
        exit(EXIT_FAILURE);
    }

    while (1) {
        printf("En attente d'un message...\n");
        nb_lus = read(cnx, texte, sizeof(texte) - 1);
        printf("read() retourne %zd.\n", nb_lus);
        if (nb_lus == -1) {
            perror("read");
            exit(EXIT_FAILURE);
        }
        if (nb_lus == 0) {
            printf("Le client a fermé la connexion.\n");
            break;
        }

        texte[nb_lus] = '\0';
        printf("Message reçu : %s", texte);

        if (strcmp(texte, "HELLO\r\n") == 0) {
            strcpy(reponse, "COUCOU LES GENS\r\n");
        } else if (strcmp(texte, "PING\r\n") == 0) {
            nombre_ping++;
            sprintf(reponse, "PONG N°%d\r\n", nombre_ping);
        } else if (strcmp(texte, "BYE BYE\r\n") == 0) {
            printf("Le client a demandé la fermeture de la connexion.\n");
            break;
        } else if (sscanf(texte, "%d*%d", &nombre1, &nombre2) == 2) {
            resultat = nombre1 * nombre2;
            sprintf(reponse, "%d\r\n", resultat);
        } else {
            printf("Message non reconnu.\n");
            continue;
        }

        printf("Envoi de la réponse : %s", reponse);
        nb_ecrits = write(cnx, reponse, strlen(reponse));
        printf("write() retourne %zd.\n", nb_ecrits);
        if (nb_ecrits == -1) {
            perror("write");
            exit(EXIT_FAILURE);
        }
    }

    close(cnx);
    close(sock);
    return EXIT_SUCCESS;
}
