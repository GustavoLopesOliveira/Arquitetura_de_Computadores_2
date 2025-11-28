#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main(){
    clock_t inicio,fim,T;
    float Tempo, media = 0;
    int c;
    int k ;
    
    float variavel1 = 3;
    float variavel2 = 1;


    for(k = 1; k<= 100; k++){
        inicio = clock();
        for(c = 1; c <= 1000000; c++) variavel1 = variavel1 * variavel2;
        fim = clock();
        Tempo = (((fim - inicio)*1000)/CLOCKS_PER_SEC);
        printf("Tempo %d : %f ms\n",k,Tempo);
        media += Tempo;
    }

    printf("Tempo gasto em media %f ms \n",media/100.0);
}
