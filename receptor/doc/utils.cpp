#include "utils.h"

#include <windows.h>
#include <shellapi.h>

//#include <vector>
//#include "cv.h"

/*************************** HOMOGRAFIAS **********************/
/*
double** calcHomografia(double* h[4], fConfig conf) {
    CvMat _h[4];
    _h[0]=cvMat(3, 3, CV_64F, h[0]);
    _h[1]=cvMat(3, 3, CV_64F, h[1]);
    _h[2]=cvMat(3, 3, CV_64F, h[2]);
    _h[3]=cvMat(3, 3, CV_64F, h[3]);

    std::vector<CvPoint2D32f> origin, dest;
    CvMat _origin, _dest;
    for (int num=0;num<4;num++) { //num homografia
        origin.resize(4);
        //std::cout << "homo: " << num << std::endl;
        switch (num) {
            case 0:
                origin[0]=cvPoint2D32f(conf.px[0],conf.py[0]);
                origin[1]=cvPoint2D32f(conf.px[1],conf.py[1]);
                origin[2]=cvPoint2D32f(conf.px[3],conf.py[3]);
                origin[3]=cvPoint2D32f(conf.px[4],conf.py[4]);
            break;
            case 1:
                origin[0]=cvPoint2D32f(conf.px[1],conf.py[1]);
                origin[1]=cvPoint2D32f(conf.px[2],conf.py[2]);
                origin[2]=cvPoint2D32f(conf.px[4],conf.py[4]);
                origin[3]=cvPoint2D32f(conf.px[5],conf.py[5]);
            break;
            case 2:
                origin[0]=cvPoint2D32f(conf.px[3],conf.py[3]);
                origin[1]=cvPoint2D32f(conf.px[4],conf.py[4]);
                origin[2]=cvPoint2D32f(conf.px[6],conf.py[6]);
                origin[3]=cvPoint2D32f(conf.px[7],conf.py[7]);
            break;
            case 3:
                origin[0]=cvPoint2D32f(conf.px[4],conf.py[4]);
                origin[1]=cvPoint2D32f(conf.px[5],conf.py[5]);
                origin[2]=cvPoint2D32f(conf.px[7],conf.py[7]);
                origin[3]=cvPoint2D32f(conf.px[8],conf.py[8]);
            break;
        }
        //for (int i=0;i<4;i++) std::cout << origin[i].x << "," << origin[i].y << std::endl;

        dest.resize(4);
        dest[0]=cvPoint2D32f(0,0);
        dest[1]=cvPoint2D32f(1,0);
        dest[2]=cvPoint2D32f(0,1);
        dest[3]=cvPoint2D32f(1,1);
        _origin = cvMat(1, 4, CV_32FC2, &origin[0] );
        _dest = cvMat(1, 4, CV_32FC2, &dest[0] );

        if( !cvFindHomography( &_origin, &_dest, &_h[num], CV_RANSAC, 5 )) std::cout << "homography error!!" << std::endl;

        h[num]=_h[num].data.db;
    }
    return h;
}

void aplyHomografia(float &rX,float &rY, double* homo) {
    //aplica la homografia
        //double* h=(double*)homo.data.db;
        double* h=homo;
        double x = rX, y = rY;
        double Z = 1./(h[6]*x + h[7]*y + h[8]);
        double X = (h[0]*x + h[1]*y + h[2])*Z;
        double Y = (h[3]*x + h[4]*y + h[5])*Z;
        rX=X; rY=Y;
}
//*/

void calcularHomografias(float *matrices, fConfig conf) {
	memset(matrices,0,sizeof(float)*8*3*3);
	float *currentMat=matrices;
	float Ox,Oy,DXx,DXy,DYx,DYy,OXx,OXy,OYx,OYy,A,Nx,Ny,Mx,My,iAMx,iAMy; // valores intermedios
	float T00, T01, T02, T10, T11, T12, T20, T21, T22; // matriz final: fila, columna (primero el vertical)
	// globales
	Mx=2; My=2;		// num maximos de sectores en x y
	for (int i=1;i<=8;i++) { // 8 triangulos (en 4 sectores)
		switch(i) {
			case 1:	//NW d
				DXx=conf.cx[1]; DXy=conf.cy[1];	//destino eje x
				DYx=conf.cx[3]; DYy=conf.cy[3]; // destino eje y
				Ox=conf.cx[0]; Oy=conf.cy[0];	// origen
				Nx=0; Ny=0;	// sector actual del cuadrante
				break;
			case 2:	//NW i
				DXx=conf.cx[1]; DXy=conf.cy[1];	// destino eje x
				DYx=conf.cx[3]; DYy=conf.cy[3]; // destino eje y
				// origen = destX+destY-esquina final 
				Ox=DXx+DYx-(conf.cx[4]);
				Oy=DXy+DYy-(conf.cy[4]);
				Nx=0; Ny=0;	// sector actual del cuadrante
				break;
			case 3:	//NE d
				DXx=conf.cx[2]; DXy=conf.cy[2];	//destino eje x
				DYx=conf.cx[4]; DYy=conf.cy[4]; // destino eje y
				Ox=conf.cx[1]; Oy=conf.cy[1];	// origen
				Nx=1; Ny=0;	// sector actual del cuadrante
				break;
			case 4:	//NE i
				DXx=conf.cx[2]; DXy=conf.cy[2];	// destino eje x
				DYx=conf.cx[4]; DYy=conf.cy[4]; // destino eje y
				// origen = destX+destY-esquina final 
				Ox=DXx+DYx-(conf.cx[5]);
				Oy=DXy+DYy-(conf.cy[5]);
				Nx=1; Ny=0;	// sector actual del cuadrante
				break;
			case 5:	//SW d
				DXx=conf.cx[4]; DXy=conf.cy[4];	//destino eje x
				DYx=conf.cx[6]; DYy=conf.cy[6]; // destino eje y
				Ox=conf.cx[3]; Oy=conf.cy[3];	// origen
				Nx=0; Ny=1;	// sector actual del cuadrante
				break;
			case 6:	//SW i
				DXx=conf.cx[4]; DXy=conf.cy[4];	// destino eje x
				DYx=conf.cx[6]; DYy=conf.cy[6]; // destino eje y
				// origen = destX+destY-esquina final 
				Ox=DXx+DYx-(conf.cx[7]);
				Oy=DXy+DYy-(conf.cy[7]);
				Nx=0; Ny=1;	// sector actual del cuadrante
				break;
			case 7:	//SE d
				DXx=conf.cx[5]; DXy=conf.cy[5];	//destino eje x
				DYx=conf.cx[7]; DYy=conf.cy[7]; // destino eje y
				Ox=conf.cx[4]; Oy=conf.cy[4];	// origen
				Nx=1; Ny=1;	// sector actual del cuadrante
				break;
			case 8:	//SE i
				DXx=conf.cx[5]; DXy=conf.cy[5];	// destino eje x
				DYx=conf.cx[7]; DYy=conf.cy[7]; // destino eje y
				// origen = destX+destY-esquina final 
				Ox=DXx+DYx-(conf.cx[8]);
				Oy=DXy+DYy-(conf.cy[8]);
				Nx=1; Ny=1;	// sector actual del cuadrante
				break;
			default: break;
		}
		// normalizar (100% a tanto x1) (y voltear eje y)
		Ox*=0.01f; Oy=1-Oy*0.01f;
		DXx*=0.01f; DXy=1-DXy*0.01f;
		DYx*=0.01f; DYy=1-DYy*0.01f;
		// intermedios
		OXx=DXx-Ox; OXy=DXy-Oy; // vector eje ox
		OYx=DYx-Ox; OYy=DYy-Oy; // vector eje oy
		A=(OXx*OYy)-(OXy*OYx);  // determinante matriz cambio de eje t
		iAMx=1/(A*Mx); iAMy=1/(A*My);
		// matriz final
		T00=OYy*iAMx;	T01=-OYx*iAMx;		T02=(Oy*OYx-Ox*OYy)*iAMx+(Nx/Mx);
		T10=-OXy*iAMy;  T11=OXx*iAMy;		T12=(Ox*OXy-Oy*OXx)*iAMy+(Ny/My);
		T20=0;			T21=0;				T22=1;
		// guardar en matriz final
		*currentMat=T00; currentMat++;
		*currentMat=T01; currentMat++;
		*currentMat=T02; currentMat++;
		*currentMat=T10; currentMat++;
		*currentMat=T11; currentMat++;
		*currentMat=T12; currentMat++;
		*currentMat=T20; currentMat++;
		*currentMat=T21; currentMat++;
		*currentMat=T22; currentMat++;
		/*
		if (i==0) {
			std::cout << " ===== Matriz 0 ==== " << std::endl;
			std::cout << "O=("<< Ox <<"," << Oy << ")" << std::endl;
			std::cout << "DX=("<< DXx << "," << DXy <<") DY=("<<DYx<<","<<DYy<<")"<<std::endl;
			std::cout << "OX=("<< OXx << "," << OXy <<") OY=("<<OYx<<","<<OYy<<")"<<std::endl;
			std::cout << "N=("<< Nx << "," << Ny << ") M=("<< Mx << "," << My << ")" << std::endl;
			std::cout << "A=" << A << "     1/(A*Mx)="<<iAMx << "    1/(A*My)="<< iAMy << std::endl;
		}
		//*/
	}
	std::cout << "Matrices recalculadas." << std::endl;
}

void aplicarHomografias(float &rX, float &rY, unsigned char *mapa, int w, int h, float *matriz) {
	int offset=(int)((((int)((1-rY)*h))+(1-rX))*w);
	unsigned char index=mapa[offset];
	if (index>0) {
		//std::cout << "sector: " << (int)index << "(" << (1-rX)*w << "," << (1-rY)*h <<")" << std::endl;
		float *currentMatriz=matriz+(3*3*(index-1));
		float fX,fY;
		fX=rX*(*currentMatriz); currentMatriz++;
		fX+=rY*(*currentMatriz); currentMatriz++;
		fX+=(*currentMatriz); currentMatriz++;
		fY=rX*(*currentMatriz); currentMatriz++;
		fY+=rY*(*currentMatriz); currentMatriz++;
		fY+=(*currentMatriz); currentMatriz++;
		rX=fX; rY=fY;
	} else {
		rX=1; rY=1;
	}
	rX=1-rX; rY=1-rY;
}


void preparaMascara(unsigned char* mascara, fConfig conf) {
    if (mascara!=NULL) {
        memset(mascara, 0, (conf.camH*conf.camW) ); // poner imagen a negro
        float marginH=10;
        float marginV=10;
		// horizontal iz-..+de  arr+..-abj 
		// bordes de seguridad (primero, por si solapan, el interior sea el correcto)
		// horizontales
		triangle(conf.cx[0]-marginH,conf.cy[0]+marginV,conf.cx[1],conf.cy[1]+marginV,conf.cx[0],conf.cy[0],mascara,conf.camW,conf.camH,1); //NW-Ha
        triangle(conf.cx[0],conf.cy[0],conf.cx[1],conf.cy[1]+marginV,conf.cx[1],conf.cy[1],mascara,conf.camW,conf.camH,1); // NW-Hb
		triangle(conf.cx[1],conf.cy[1]+marginV,conf.cx[2]+marginH,conf.cy[2]+marginV,conf.cx[1],conf.cy[1],mascara,conf.camW,conf.camH,3); // NE-Ha
        triangle(conf.cx[1],conf.cy[1],conf.cx[2]+marginH,conf.cy[2]+marginV,conf.cx[2],conf.cy[2],mascara,conf.camW,conf.camH,3);  // NE-Hb
		triangle(conf.cx[6],conf.cy[6],conf.cx[7],conf.cy[7],conf.cx[6]-marginH,conf.cy[6]-marginV,mascara,conf.camW,conf.camH,6); //SW-Ha
        triangle(conf.cx[6]-marginH,conf.cy[6]-marginV,conf.cx[7],conf.cy[7],conf.cx[7],conf.cy[7]-marginV,mascara,conf.camW,conf.camH,6); // SW-Hb
		triangle(conf.cx[7],conf.cy[7],conf.cx[8],conf.cy[8],conf.cx[7],conf.cy[7]-marginV,mascara,conf.camW,conf.camH,8); // SE-Ha
        triangle(conf.cx[7],conf.cy[7]-marginV,conf.cx[8],conf.cy[8],conf.cx[8]+marginH,conf.cy[8]-marginV,mascara,conf.camW,conf.camH,8);  // SE-Hb
		// verticales
		triangle(conf.cx[0]-marginH,conf.cy[0]+marginV,conf.cx[0],conf.cy[0],conf.cx[3],conf.cy[3],mascara,conf.camW,conf.camH,1); // NW-Va
		triangle(conf.cx[0]-marginH,conf.cy[0]+marginV,conf.cx[3],conf.cy[3],conf.cx[3]-marginH,conf.cy[3],mascara,conf.camW,conf.camH,1); // NW-Vb
		triangle(conf.cx[3]-marginH,conf.cy[3],conf.cx[3],conf.cy[3],conf.cx[6],conf.cy[6],mascara,conf.camW,conf.camH,5); // SW-Va
		triangle(conf.cx[3]-marginH,conf.cy[3],conf.cx[6],conf.cy[6],conf.cx[6]-marginH,conf.cy[6]-marginV,mascara,conf.camW,conf.camH,5); // SW-Vb
		triangle(conf.cx[2],conf.cy[2],conf.cx[2]+marginH,conf.cy[2]+marginV,conf.cx[5],conf.cy[5],mascara,conf.camW,conf.camH,4); // NE-Va
		triangle(conf.cx[2]+marginH,conf.cy[2]+marginV,conf.cx[5]+marginH,conf.cy[5],conf.cx[5],conf.cy[5],mascara,conf.camW,conf.camH,4); // NE-Vb
		triangle(conf.cx[5],conf.cy[5],conf.cx[5]+marginH,conf.cy[5],conf.cx[8],conf.cy[8],mascara,conf.camW,conf.camH,8); // SE-Va
		triangle(conf.cx[5]+marginH,conf.cy[5],conf.cx[8]+marginH,conf.cy[8]-marginV,conf.cx[8],conf.cy[8],mascara,conf.camW,conf.camH,8); // SE-Vb
		// areas interiores (despues, por si tienen que sobreescribir sobre bordes que solapen)
		 // NW
		triangle(conf.cx[0],conf.cy[0],conf.cx[1],conf.cy[1],conf.cx[3],conf.cy[3],mascara,conf.camW,conf.camH,1);
        triangle(conf.cx[3],conf.cy[3],conf.cx[1],conf.cy[1],conf.cx[4],conf.cy[4],mascara,conf.camW,conf.camH,2);
		// NE
        triangle(conf.cx[1],conf.cy[1],conf.cx[2],conf.cy[2],conf.cx[4],conf.cy[4],mascara,conf.camW,conf.camH,3);
        triangle(conf.cx[4],conf.cy[4],conf.cx[2],conf.cy[2],conf.cx[5],conf.cy[5],mascara,conf.camW,conf.camH,4);
        // SW
        triangle(conf.cx[3],conf.cy[3],conf.cx[4],conf.cy[4],conf.cx[6],conf.cy[6],mascara,conf.camW,conf.camH,5);
        triangle(conf.cx[6],conf.cy[6],conf.cx[4],conf.cy[4],conf.cx[7],conf.cy[7],mascara,conf.camW,conf.camH,6);
        // SE
        triangle(conf.cx[4],conf.cy[4],conf.cx[5],conf.cy[5],conf.cx[7],conf.cy[7],mascara,conf.camW,conf.camH,7);
        triangle(conf.cx[7],conf.cy[7],conf.cx[5],conf.cy[5],conf.cx[8],conf.cy[8],mascara,conf.camW,conf.camH,8);
    }
}

void aplicaMascara(unsigned char* &_th, int w, int h, bool color, unsigned char* mascara) {
    if (mascara!=NULL && _th!=NULL) {
        unsigned char* th=_th;
        unsigned char* mask=mascara;
        int canales=(color)?4:1;
        for (int i=0;i<h;i++) {
            for (int j=0;j<(w);j++) {
                for (int canal=0;canal<canales;canal++) {
                    if ((*mask)==0) (*th)=96; // si la mascara es 0... tiro a negro/blanco/gris
					//(*th)=(*th)+(((*mask)%2)+1)*15;	// pintar los sectores
                    th++;
                }
                mask++; // la mascara es monocromo (1 char por pixel)
            }
        }
    }
}

void normalizarLuz(unsigned char* &_th, int w, int h, float uo, float uw, bool color, unsigned char* mascara) {
	if (_th!=NULL) {
        unsigned char* th=_th;
		unsigned char* mask=mascara;
        int canales=(color)?4:1;
		// calcular max y min, para medio(umbral)
		int max=0,min=256*3,med=0,medHi,medLo,medDist,val;
		for (int i=0;i<h;i++) {
            for (int j=0;j<(w);j++) {
				val=0;
                for (int canal=0;canal<canales;canal++) {
					if ((*mask)!=0) val+=(*th); // solo contar si la mascara no es 0... (ignorar el marco)
                    th++;
                }
				if (val>max) max=val;
				if (val<min) min=val;
				mask++; // la mascara es monocromo (1 char por pixel)
            }
        }
		med=(unsigned int)((max+min)*0.5f*0.33f);
		med=(unsigned int)(med*(1.0f+uo)); // subir o bajar el umbral medio
		medHi=(unsigned int)(med*(1.0f+uw)); // calcular umbrales con amplitud
		medLo=(unsigned int)(med*(1.0f-uw));
		medDist=(medHi-medLo);
		if (medDist!=0) medDist=255/medDist;
		//std::cout << "med: " << med << "     max:" << max << " min:" << min << std::endl;
		th=_th; // volver al inicio de la imagen
		unsigned char current;
        for (int i=0;i<h;i++) {
            for (int j=0;j<(w);j++) {
                for (int canal=0;canal<canales;canal++) {
					current=(*th);
					if (current>=medHi) current=255;
					else if (current<=medLo) current=0;
					else current=(current-medLo)*medDist;
					(*th)=current;
                    th++;
                }
            }
        }
    }
}

inline int iround(float x)
{
  //int t;
  //asm("fld  x\nfistp t");
  //return t;
  return (int)x;
}

// difinido en WinDef
//int min(int a,int b) {return (a<b)?a:b;};
//int max(int a,int b) {return (a>b)?a:b;};

void triangle(float v1x, float v1y, float v2x, float v2y, float v3x, float v3y, unsigned char *image, int stride, int height, unsigned char value=0xFF)
{
    // clip margins
    //*
    if (v1y<0) v1y=0;
    if (v2y<0) v2y=0;
    if (v3y<0) v3y=0;
    if (v1y>=100) v1y=100;
    if (v2y>=100) v2y=100;
    if (v3y>=100) v3y=100;
    if (v1x<0) v1x=0;
    if (v2x<0) v2x=0;
    if (v3x<0) v3x=0;
    if (v1x>=100) v1x=100;
    if (v2x>=100) v2x=100;
    if (v3x>=100) v3x=100;
    //*/

	// voltear vertical
	// 100-y
	//v1y=100-v1y;
	//v2y=100-v2y;
	//v3y=100-v3y;
	// voltear horizontal
	// 100-x
	v1x=100-v1x;
	v2x=100-v2x;
	v3x=100-v3x;
	// reordenar sentido de los vertices
	// swap v2<->v3
	float temp;
	temp=v2x; v2x=v3x; v3x=temp;
	temp=v2y; v2y=v3y; v3y=temp;

    // 28.4 fixed-point coordinates
    const int Y1 = iround(16.0f * v1y * height * 0.01f);
    const int Y2 = iround(16.0f * v2y * height * 0.01f);
    const int Y3 = iround(16.0f * v3y * height * 0.01f);

    const int X1 = iround(16.0f * v1x * stride * 0.01f);
    const int X2 = iround(16.0f * v2x * stride * 0.01f);
    const int X3 = iround(16.0f * v3x * stride * 0.01f);


    // Deltas
    const int DX12 = X1 - X2;
    const int DX23 = X2 - X3;
    const int DX31 = X3 - X1;

    const int DY12 = Y1 - Y2;
    const int DY23 = Y2 - Y3;
    const int DY31 = Y3 - Y1;

    // Fixed-point deltas
    const int FDX12 = DX12 << 4;
    const int FDX23 = DX23 << 4;
    const int FDX31 = DX31 << 4;

    const int FDY12 = DY12 << 4;
    const int FDY23 = DY23 << 4;
    const int FDY31 = DY31 << 4;

    // Bounding rectangle
    int minx = (min(min(X1, X2), X3) + 0xF) >> 4;
    int maxx = (max(max(X1, X2), X3) + 0xF) >> 4;
    int miny = (min(min(Y1, Y2), Y3) + 0xF) >> 4;
    int maxy = (max(max(Y1, Y2), Y3) + 0xF) >> 4;

    unsigned char* colorBuffer=image;
    colorBuffer += miny * stride;

    // Half-edge constants
    int C1 = DY12 * X1 - DX12 * Y1;
    int C2 = DY23 * X2 - DX23 * Y2;
    int C3 = DY31 * X3 - DX31 * Y3;

    // Correct for fill convention
    if(DY12 < 0 || (DY12 == 0 && DX12 > 0)) C1++;
    if(DY23 < 0 || (DY23 == 0 && DX23 > 0)) C2++;
    if(DY31 < 0 || (DY31 == 0 && DX31 > 0)) C3++;

    int CY1 = C1 + DX12 * (miny << 4) - DY12 * (minx << 4);
    int CY2 = C2 + DX23 * (miny << 4) - DY23 * (minx << 4);
    int CY3 = C3 + DX31 * (miny << 4) - DY31 * (minx << 4);

    for(int y = miny; y < maxy; y++)
    {
        int CX1 = CY1;
        int CX2 = CY2;
        int CX3 = CY3;

        for(int x = minx; x < maxx; x++)
        {
            if(CX1 > 0 && CX2 > 0 && CX3 > 0)
            {
                colorBuffer[x] = value; // 1=blanco (0/1 only)
            }

            CX1 -= FDY12;
            CX2 -= FDY23;
            CX3 -= FDY31;
        }

        CY1 += FDX12;
        CY2 += FDX23;
        CY3 += FDX31;

        colorBuffer += stride;
    }
}


bool LanzarApp(std::string path, std::string cmd) {
	std::wstring wPath=std::wstring(path.begin(), path.end());
	std::wstring wCmd=std::wstring(cmd.begin(), cmd.end());
    SHELLEXECUTEINFO ShellInfo; // Name structure
    memset(&ShellInfo, 0, sizeof(ShellInfo)); // Set up memory block
    ShellInfo.cbSize = sizeof(ShellInfo); // Set up structure size
    ShellInfo.hwnd = NULL; // Calling window handle
    ShellInfo.lpVerb = NULL; // "open"/"launch"Open the file with default program
	ShellInfo.lpFile = wCmd.c_str(); // File to open
	ShellInfo.lpDirectory = wPath.c_str(); // Working path
    ShellInfo.nShow = SW_NORMAL; // Open in normal window
    //ShellInfo.fMask = SEE_MASK_NOCLOSEPROCESS; // Necessary if you want to wait for spawned process
    return (ShellExecuteEx(&ShellInfo)==TRUE); // Call to function
    //if (res)
    //    WaitForSingleObject(ShellInfo.hProcess, INFINITE); // wait forever for process to finish
	//return res;
}
