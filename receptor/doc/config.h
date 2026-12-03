#ifndef CONFIG_H_INCLUDED
#define CONFIG_H_INCLUDED

#include <iostream>
#include <stdio.h>

// Configuracion del sistema
class fConfig {
    public:
        fConfig();
        ~fConfig();

    void loadConfig(std::string file);
    void saveConfig(std::string file);
	void verbose();

	int camW, camH;

    float cx[9], cy[9];		// camera points
	float vx[5], vy[5];		// vista points

	float sx,sy;		// escala de ejes x,y
	float ox,oy;		// offset de ejex x,y
	float sf,sh;			// escala de fichas, escala de huecos

	float kx,ky;		// coeficiente de distorsion [ x=x*(1+kx*r2) y=y*(1+ky*r2) r2=x*x+y*y ]

	float uo,uw; //	 umbral offset, umbral width

	float *matriz;  // 8 matrices (por sección), de 3x3

	bool loaded;
};


#endif // CONFIG_H_INCLUDED
