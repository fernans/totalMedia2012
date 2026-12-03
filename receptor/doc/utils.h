#ifndef UTILS_H_INCLUDED
#define UTILS_H_INCLUDED

#include "config.h"

/*************************** HOMOGRAFIAS **********************/


void calcularHomografias(float *matriz, fConfig conf); // matriz de 8x3x3 floats
void aplicarHomografias(float &rX, float &rY, unsigned char *mapa, int w, int h, float *matriz); //mapa para saber que matriz aplicar, matrices de 8x4x4 floats
void preparaMascara(unsigned char* mascara, fConfig conf);
void aplicaMascara(unsigned char* &img, int w, int h, bool color, unsigned char* mascara);
void normalizarLuz(unsigned char* &img, int w, int h, float uo, float uw, bool color, unsigned char* mascara);
void triangle(float v1x, float v1y, float v2x, float v2y, float v3x, float v3y, unsigned char *image, int stride, int height, unsigned char value);

bool LanzarApp(std::string path, std::string cmd);

//void aplyHomografia(float &rX,float &rY, double* homo);

#endif // UTILS_H_INCLUDED
