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
    const char reponse[] = "Bonjour, le serveur vous répond.\n";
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

    printf("Lecture d'un bloc de texte...\n");
    nb_lus = read(cnx, texte, sizeof(texte) - 1);
    printf("read() retourne %zd.\n", nb_lus);
    if (strcmp(texte, "BYE BYE") == 0) {
        printf("Le client a demandé la fermeture de la connexion.\n");
        close(cnx);
        close(sock);
        exit(EXIT_SUCCESS);
    }
    if (nb_lus == -1) {
        perror("read");
        exit(EXIT_FAILURE);
    }
    if (nb_lus == 0) {
        printf("Le client a fermé la connexion sans envoyer de texte.\n");
    } else {
        texte[nb_lus] = '\0';
        printf("Texte recu : %s\n", texte);
    }

    printf("Envoi d'un bloc de texte au client...\n");
    nb_ecrits = write(cnx, reponse, sizeof(reponse) - 1);
    printf("write() retourne %zd octets sur %zu.\n",
           nb_ecrits, sizeof(reponse) - 1);
    if (nb_ecrits == -1) {
        perror("write");
        exit(EXIT_FAILURE);
    }
    if ((size_t)nb_ecrits < sizeof(reponse) - 1) {
        printf("L'envoi du bloc de texte est incomplet.\n");
    }
}
