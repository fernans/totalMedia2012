#include "AppWindow.h"

#include <S3DClient_Wrapper.h>
#include <S3DX/S3DXAIVariable.h>

#include <stdio.h>
#include <stdlib.h>

#include <AR/gsub.h>
#include <AR/video.h>
#include <AR/param.h>
#include <AR/ar.h>

#include <math/umatrix.h>
#include <math/matrix4.h>

#include "utils.h"

#include "SendKeys.h"

/**************************************************  GENERAL ********************************************/

AppWindow::AppWindow(const char* label=0) : Fl_Window(320,90,label),
    btExit(240,60,40,20,"Exit"),
    btFullscreen(220,10,90,20,"FullScreen")
{
	FULLSCREEN_W=640;	// 1920	
    FULLSCREEN_H=400;	// 1200
    FULLSCREEN_X=   0;
    FULLSCREEN_Y=   0;
	calibrando=false;
}

AppWindow::~AppWindow() {
	EndServer();
    EndShiva();
    EndAR();
}

void AppWindow::InitAll() {
	// cargar archivo de configuracion
	config.loadConfig("config.xml");
	// crear ventana principal (Control)
    InitFLTK();
	// crear entorno 3D
    InitShiva();
	// inicializar reconocimiento de etiquetas
    InitAR();
	mascara = new unsigned char[(config.camH*config.camW)];
	preparaMascara(mascara,config);
	calcularHomografias(config.matriz,config);
	resetPantallas(); // Lanzar App e Iniciar Server
	// comenzar a recibir imagenes y procesar
    Fl::add_timeout(1.0, callback, this);
}

void AppWindow::resetPantallas() {
	// lanzar aplicacion de control de pantalla
	// LanzarApp("videos","videoPlayer_pantallas.bat");
	// crear servidor
	InitServer();
}


/***********************************************  FLTK  **********************************************/
void AppWindow::InitFLTK() {
    btFullscreen.callback(btFullscreen_callback,this);
    btExit.callback(btExit_callback,this);
    end();
    this->make_current();
}

/***********************************************  SHIVA **********************************************/


void AppWindow::InitShiva() {
//    if ( S3DClient_LoadDLL ( ) ) {
        if (S3DClient_Init ( "." )) {
            S3DClient_SetFullscreen( false ) ;
            S3DClient_SetClientType( S3DClient_Type_StandAlone ) ;
            //S3DClient_InstallCurrentUserEventHook( "TEST_SDK", "onMouseMove", MyMouseMoveCallback, NULL );
            //S3DClient_LoadPack( NULL, NULL, NULL );
            S3DClient_LoadPack( "file://S3DStartup.stk","file://main.stk", NULL); // "file://TEST_SDK.stk", NULL);
            std::cout << "Shiva DLL instalada\n";
			SetFullscreenShiva(); // <<-- INICIO A RESOLUCION COMPLETA --<<
			//S3DClient_SetGraphicContainer( NULL, 0,0, FULLSCREEN_W,FULLSCREEN_H);
            //S3DClient_SetInputContainer( NULL, 0,0, FULLSCREEN_W,FULLSCREEN_H);
			S3DClient_InstallCurrentUserEventHook( "aiMain", "onQuit", MyQuitCallback, this );
			S3DClient_InstallCurrentUserEventHook( "asCalib", "onIniciar", MyInitCallback, this );
			S3DClient_InstallCurrentUserEventHook( "asCalib", "onSetCalibration", MySetCalibrationCallback, this );
			S3DClient_InstallCurrentUserEventHook( "asCalib", "onSetConfig", MySetConfigCallback, this );
			S3DClient_InstallCurrentUserEventHook( "asCalib", "onSaveConfig", MySaveConfigCallback, this );
			S3DClient_InstallCurrentUserEventHook( "asCalib", "onSaveConfigFinal", MySaveConfigFinalCallback, this );
			S3DClient_InstallCurrentUserEventHook( "aiMain", "onEnviarTecla", MyEnviarTecla, this);
        } else std::cout << "Error shivaINIT\n";
 //   } else std::cout << "Error shivaDLL\n";
}

void AppWindow::EndShiva() {
    // -SHIVA- desinstalar DLL
    S3DClient_Shutdown  ( ) ;
    //S3DClient_FreeDLL   ( ) ;
}

void AppWindow::SetFullscreenShiva() {
    S3DClient_SetFullscreen( false ) ;
    S3DClient_SetGraphicContainer( NULL, FULLSCREEN_X, FULLSCREEN_Y, FULLSCREEN_W, FULLSCREEN_H);
    //S3DClient_SetInputContainer( NULL, 0,0, FULLSCREEN_W, FULLSCREEN_H);
}

void AppWindow::MyQuitCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
    //if ( _pArguments && ( _iArgumentCount == 10 ) )
    //const S3DX::AIVariable *pVariables = (const S3DX::AIVariable *)_pArguments ;
    //((AppWindow*)_pUserData);
    //AppWindow* _this=((AppWindow*)_pUserData);
	//_this->SetHalfscreenShiva();
	//S3DClient_SetFullscreen( false ) ;
    //S3DClient_SetGraphicContainer( NULL, 0,0, 680, 383); //tamaño mini
	AppWindow* _this=((AppWindow*)_pUserData);
    _this->hide(); // salir
}

void AppWindow::MyInitCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
   std::cout << "Iniciar Callback";
   ((AppWindow*)_pUserData)->EnviarCalibracion();
}

void AppWindow::MySetCalibrationCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
	std::cout << "Set Calibration Callback: ";
	const S3DX::AIVariable *pVariables = (const S3DX::AIVariable *)_pArguments;
	AppWindow* _this=((AppWindow*)_pUserData);
	_this->calibrando=(pVariables[0].GetBooleanValue());
	std::cout << _this->calibrando << std::endl;
	if (_this->calibrando) {
		_this->EnviarCalibracion();
	}
}

void AppWindow::EnviarCalibracion() {
	// enviar datos por medio de llamadas a: asMain.SetConfig id, x,y
	fConfig config=this->config;
	if (config.loaded) {
		S3DX::AIVariable valores[3];
		valores[0].SetStringValue("I"); valores[1].SetNumberValue(config.vx[0]); valores[2].SetNumberValue(config.vy[0]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("O"); valores[1].SetNumberValue(config.vx[1]); valores[2].SetNumberValue(config.vy[1]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("K"); valores[1].SetNumberValue(config.vx[2]); valores[2].SetNumberValue(config.vy[2]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("L"); valores[1].SetNumberValue(config.vx[3]); valores[2].SetNumberValue(config.vy[3]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("P"); valores[1].SetNumberValue(config.vx[4]); valores[2].SetNumberValue(config.vy[4]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);

		valores[0].SetStringValue("S"); valores[1].SetNumberValue(config.sx); valores[2].SetNumberValue(config.sy);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("D"); valores[1].SetNumberValue(config.ox); valores[2].SetNumberValue(config.oy);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("F"); valores[1].SetNumberValue(config.sf); valores[2].SetNumberValue(config.sh);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);

		valores[0].SetStringValue("1"); valores[1].SetNumberValue(config.cx[0]); valores[2].SetNumberValue(config.cy[0]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("2"); valores[1].SetNumberValue(config.cx[1]); valores[2].SetNumberValue(config.cy[1]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("3"); valores[1].SetNumberValue(config.cx[2]); valores[2].SetNumberValue(config.cy[2]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("4"); valores[1].SetNumberValue(config.cx[3]); valores[2].SetNumberValue(config.cy[3]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("5"); valores[1].SetNumberValue(config.cx[4]); valores[2].SetNumberValue(config.cy[4]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("6"); valores[1].SetNumberValue(config.cx[5]); valores[2].SetNumberValue(config.cy[5]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("7"); valores[1].SetNumberValue(config.cx[6]); valores[2].SetNumberValue(config.cy[6]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("8"); valores[1].SetNumberValue(config.cx[7]); valores[2].SetNumberValue(config.cy[7]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
		valores[0].SetStringValue("9"); valores[1].SetNumberValue(config.cx[8]); valores[2].SetNumberValue(config.cy[8]);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);

		valores[0].SetStringValue("R"); valores[1].SetNumberValue(config.kx); valores[2].SetNumberValue(config.ky);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);

		valores[0].SetStringValue("U"); valores[1].SetNumberValue(config.uo); valores[2].SetNumberValue(config.uw);
		S3DClient_SendEventToCurrentUser("asCalib", "onSetConfig", 3, valores);
	}
}

void AppWindow::MySetConfigCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData ) 
{
	std::cout << "Set Config Callback" << std::endl;
	// se ha enviado id, x,y   a shiva
}

void AppWindow::MySaveConfigCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
	std::cout << "Save Config Callback";
	// guardar dato  id, x,y  desde shiva
	if (_iArgumentCount==3 && _pArguments) {
		AppWindow* _this=(AppWindow*)_pUserData;
		S3DX::AIVariable* pVariables = (S3DX::AIVariable*)_pArguments;
		std::string id = std::string(pVariables[0].GetStringValue());
		float x = pVariables[1].GetNumberValue();
		float y = pVariables[2].GetNumberValue();
		if (id=="I") {_this->config.vx[0]=x; _this->config.vy[0]=y;}
		if (id=="O") {_this->config.vx[1]=x; _this->config.vy[1]=y;}
		if (id=="K") {_this->config.vx[2]=x; _this->config.vy[2]=y;}
		if (id=="L") {_this->config.vx[3]=x; _this->config.vy[3]=y;}
		if (id=="P") {_this->config.vx[4]=x; _this->config.vy[4]=y;}

		if (id=="1") {_this->config.cx[0]=x; _this->config.cy[0]=y;}
		if (id=="2") {_this->config.cx[1]=x; _this->config.cy[1]=y;}
		if (id=="3") {_this->config.cx[2]=x; _this->config.cy[2]=y;}
		if (id=="4") {_this->config.cx[3]=x; _this->config.cy[3]=y;}
		if (id=="5") {_this->config.cx[4]=x; _this->config.cy[4]=y;}
		if (id=="6") {_this->config.cx[5]=x; _this->config.cy[5]=y;}
		if (id=="7") {_this->config.cx[6]=x; _this->config.cy[6]=y;}
		if (id=="8") {_this->config.cx[7]=x; _this->config.cy[7]=y;}
		if (id=="9") {_this->config.cx[8]=x; _this->config.cy[8]=y;}

		if (id=="R") {_this->config.kx=x; _this->config.ky=y;}

		if (id=="S") {_this->config.sx=x; _this->config.sy=y;}
		if (id=="F") {_this->config.sf=x; _this->config.sh=y;}
		if (id=="D") {_this->config.ox=x; _this->config.oy=y;}

		if (id=="U") {_this->config.uo=x; _this->config.uw=y;}

		_this->config.loaded=true;

		std::cout << "id: " << id << " (" << x << ", " << y << ")" << std::endl;
	}
}

void AppWindow::MySaveConfigFinalCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
	std::cout << "Save Config Final Callback" << std::endl;
	AppWindow* _this=(AppWindow*)_pUserData;
	// aplicar configuracion
	preparaMascara(_this->mascara,_this->config);
	calcularHomografias(_this->config.matriz,_this->config);

	// guardar la configuracion al disco
	_this->config.saveConfig("config.xml");
}

void AppWindow::MyEnviarTecla( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
	std::cout << "Enviar Tecla Callback "; // << std::endl;

	AppWindow* _this=(AppWindow*)_pUserData;

	S3DX::AIVariable* pVariables = (S3DX::AIVariable*)_pArguments;
	unsigned char tecla = (pVariables[0].GetStringValue())[0];

	_this->EnviarDatos(tecla);
	

	/*
	// componer envio de teclas
	S3DX::AIVariable* pVariables = (S3DX::AIVariable*)_pArguments;
	std::string teclas = "{APPACTIVATE pantallas}";
	teclas.append(std::string(pVariables[0].GetStringValue()));
	// convertir a t char
	std::basic_string<TCHAR> tteclas;
	tteclas.append(teclas.begin(), teclas.end());
	// enviar
	CSendKeys enviador;
	enviador.SendKeys(tteclas.c_str());
	std::cout << teclas.c_str() << std::endl; // mostrar teclas enviadas
	//*/
}

void AppWindow::PaintShiva()
{
		S3DClient_RunOneFrame();
}



/***********************************************  AR TOOLKIT **********************************************/


void AppWindow::InitAR()
{
    //////////////////////////////////// config
    char *vconf = "Data/camera.xml";
    char *cparam_name    = "Data/camera_para.dat";
    int patt_num = _PATT_NUM_;

    char *patt_name[]    = {
        "Data/number1.pat.txt",
        "Data/number2.pat.txt",
        "Data/number3.pat.txt",
        "Data/number4.pat.txt",
        "Data/number5.pat.txt",
        "Data/number6.pat.txt",
        "Data/number7.pat.txt",
        "Data/number8.pat.txt",
		"Data/number9.pat.txt"
        };
    thresh=100;
    conf=0.4f;


    ///////////////////////////////////////////////

    ARParam  cparam;
    ARParam  wparam;

    /* open the video path */
    if( arVideoOpen( vconf ) < 0 ) exit(0);

    /* find the size of the window */
    if( arVideoInqSize(&xsize, &ysize) < 0 ) exit(0);
    printf("Image size (x,y) = (%d,%d)\n", xsize, ysize);
	config.camW=xsize;
	config.camH=ysize;

    /* set the initial camera parameters */
    if( arParamLoad(cparam_name, 1, &wparam) < 0 )
	{
        printf("Camera parameter load error !!\n");
        exit(0);
    }
    arParamChangeSize( &wparam, xsize, ysize, &cparam );
    arInitCparam( &cparam );
    printf("*** Camera Parameter ***\n");
    arParamDisp( &cparam );

    for (int i=0;i<patt_num;i++)
    if( (patt_id[i]=arLoadPatt(patt_name[i])) < 0 )
	{
        printf("pattern load error !!  %d\n",i);
        exit(0);
    }

    for (int i=0;i<patt_num;i++) encontrado[i]=false;

    arVideoCapStart();
}


void AppWindow::UpdateAR() {
    ARUint8         *dataPtr;
    ARMarkerInfo    *marker_info;
    int             marker_num=0;
    int             j, k;
    int             patt_detected;
    int             markIndex[_PATT_NUM_];

    /* grab a vide frame */
    if( (dataPtr = (ARUint8 *)arVideoGetImage()) == NULL ) {
        return; // no hacer nada, esperar a siguiente intervalo para tomar imagen
    }
    ////////// TENEMOS IMAGEN

	// -------------- APLICAR MASCARA ---------------
	if (mascara!=NULL) {
		aplicaMascara(dataPtr, config.camW, config.camH, true, mascara);
		normalizarLuz(dataPtr, config.camW, config.camH, config.uo, config.uw, true, mascara);
	}

	// ---------------- DETECTAR MARCAS ----------------
    /* detect the markers in the video frame */
    if( arDetectMarker(dataPtr, thresh, &marker_info, &marker_num) < 0 ) {
		std::cout << "error en arDetectMarker" << std::endl;
        EndAR();
        exit(0); // si ARToolkit falla, nos salimos del todo
    }
    //arDetectMarkerLite(dataPtr, thresh, &marker_info, &marker_num); //dataPtr


    // ----------------- MANDAR IMAGEN A SHIVA -------------------
	if (calibrando) {
		unsigned int h;
		unsigned char r,g,b,a;
		ARUint8  *img=dataPtr;
		h=S3DClient_GetPixelMapHandle("pmFondo");
		if (h>0)
		{
			S3DClient_LockPixelMap(h);
			for (int y=0;y<ysize;y++)
				for (int x=(xsize-1);x>=0;x--)
				{
					a=255;
					b=img[0];
					g=img[1];
					r=img[2];

					S3DClient_SetPixelMapPixel(h,x,y,r,g,b,a);
					img+=4;
				}
			// pintar lineas rojas en la imagen de camara
			for (int y=ysize-1;y>=0;y--) { // verticales
				S3DClient_SetPixelMapPixel(h,(unsigned int)(xsize*0.125),y,255,255,0,0);
				S3DClient_SetPixelMapPixel(h,(unsigned int)(xsize*0.875),y,255,255,0,0);
				S3DClient_SetPixelMapPixel(h,(unsigned int)(xsize*0.375),y,255,255,0,0);
				S3DClient_SetPixelMapPixel(h,(unsigned int)(xsize*0.625),y,255,255,0,0);
				S3DClient_SetPixelMapPixel(h,0,y,255,0,0,255);
				S3DClient_SetPixelMapPixel(h,(unsigned int)(xsize*0.25f),y,255,0,0,255);
				S3DClient_SetPixelMapPixel(h,(unsigned int)(xsize*0.5f),y,255,0,0,255);
				S3DClient_SetPixelMapPixel(h,(unsigned int)(xsize*0.75f),y,255,0,0,255);
				S3DClient_SetPixelMapPixel(h,xsize-1,y,255,0,0,255);
			}
			for (int x=xsize-1;x>=0;x--) { // horizontales
				S3DClient_SetPixelMapPixel(h,x,(unsigned int)(ysize*0.125),255,255,0,0);
				S3DClient_SetPixelMapPixel(h,x,(unsigned int)(ysize*0.875),255,255,0,0);
				S3DClient_SetPixelMapPixel(h,x,(unsigned int)(ysize*0.625),255,255,0,0);
				S3DClient_SetPixelMapPixel(h,x,(unsigned int)(ysize*0.375),255,255,0,0);
				S3DClient_SetPixelMapPixel(h,x,0,255,0,0,255);
				S3DClient_SetPixelMapPixel(h,x,(unsigned int)(ysize*0.25f),255,0,0,255);
				S3DClient_SetPixelMapPixel(h,x,(unsigned int)(ysize*0.5f),255,0,0,255);
				S3DClient_SetPixelMapPixel(h,x,(unsigned int)(ysize*0.75f),255,0,0,255);
				S3DClient_SetPixelMapPixel(h,x,ysize-1,255,0,0,255);
			}
			S3DClient_UnlockPixelMap(h);
		}
	}
	// -------------------- fin MANDAR IMAGEN A SHIVA --------------

    /////////// IR PIDIENDO SIGUIENTE FRAME
    arVideoCapNext();

    // USAR LAS (8) MARCAS ENCONTRADAS

    for (k=0;k<_PATT_NUM_;k++) markIndex[k]=-1;
    // buscamos entre los markers encontrados (los de maxima confidence) (y nos quedamos su indice)
	for (j = 0; j < marker_num; j++ )
    {
		if (marker_info[j].id>-1 && marker_info[j].cf>=conf) {
			k=marker_info[j].id;
			if (markIndex[k]==-1 || marker_info[j].cf>marker_info[markIndex[k]].cf)
			{
				markIndex[k]=j;
			}
		}
    }

	//std::cout << "." << std::endl;
    for (k=0;k<_PATT_NUM_;k++) { //para cada posible marca
		patt_detected=markIndex[k];
        if( markIndex[k]!=-1) // si visible (encontrado)
        {
			double patt_center[2];        //centro(2d) donde a encontrado el patrón
			patt_center[0]=0; patt_center[1]=0;

            /* get the transformation between the marker and the real camera */
            if (encontrado[k]) {
                arGetTransMatCont(&marker_info[patt_detected], patt_trans[k], patt_center, 0.8, patt_trans[k]);
            } else {
                arGetTransMat(&marker_info[patt_detected], patt_center, 0.8, patt_trans[k]);
            }


			//pasar matriz AR (3x4) a completa (4x4)
            double mat[16];
            for (int i=0;i<3;i++) {
                for (int j=0;j<4;j++)
                    mat[4*i+j]=patt_trans[k][i][j];
            }
            for (int i=0;i<3;i++) mat[4*3+i]=0; // 1
            mat[4*3+3]=1;

            Matrix *inmat=new Matrix(mat);
            UnMatrix unmat=inmat->unmatrix();
			
			float posX1 = (float)marker_info[patt_detected].pos[0];
			float posY1 = (float)marker_info[patt_detected].pos[1];

            // de camara (0..640, 0.480) a universales (0..1, 0..1)
			posX1=1-(posX1/xsize);
			posY1=1-(posY1/ysize);
			//std::cout << "(" << (k+1) << ") X:" << posX1 <<" Y:" << posY1 << std::endl;
			// aplicar correccion de camara (homografias)
			aplicarHomografias(posX1,posY1,mascara,config.camW,config.camH,config.matriz);

			// de universales (0..1) a centradas (-1..0..1)
			posX1=(posX1*2)-1; posX1*=-1;
			posY1=(posY1*2)-1; posY1*=-1;

			// enviar posicion a Shiva
            S3DX::AIVariable aArgumentsP [7] ;
            aArgumentsP[0].SetNumberValue( (float)(k) );
			aArgumentsP[1].SetNumberValue( posX1 );
			aArgumentsP[2].SetNumberValue( posY1 );
            //aArgumentsP[1].SetNumberValue( (float)unmat[U_TRANSX]);
            //aArgumentsP[2].SetNumberValue( (float)unmat[U_TRANSY]);
            //aArgumentsP[3].SetNumberValue( (float)unmat[U_TRANSZ]);	//--
			aArgumentsP[3].SetNumberValue( (float)10.0f);	//--
            aArgumentsP[4].SetNumberValue( (float)(unmat[U_ROTATEX]*M_DEG_PI));
			//aArgumentsP[4].SetNumberValue( (float)(0));
            aArgumentsP[5].SetNumberValue( (float)(unmat[U_ROTATEY]*M_DEG_PI));
			//aArgumentsP[5].SetNumberValue( (float)(0));
            aArgumentsP[6].SetNumberValue( (float)(unmat[U_ROTATEZ]*M_DEG_PI));
			//aArgumentsP[6].SetNumberValue( (float)(0));

            S3DClient_SendEventToCurrentUser("aiMain","onSetTrans",7,(const void *)aArgumentsP);
			std::cout << "(" << (k+1) << ") X:" << posX1 <<" Y:" << posY1<< " Z:" << (float)unmat[U_TRANSZ] << " RX:" << (float)(unmat[U_ROTATEX]*M_DEG_PI) << " RY:" << (float)(unmat[U_ROTATEY]*M_DEG_PI) << " RZ:" << (float)(unmat[U_ROTATEZ]*M_DEG_PI) << std::endl;


			// Informar de APARECER
            if (!encontrado[k]) {
                S3DX::AIVariable aArguments[1] ;
                aArguments[0].SetNumberValue( (float)(k) );
                S3DClient_SendEventToCurrentUser("aiMain","onSetId",1,(const void *)aArguments);
            }

			delete inmat; // para no dejar memoria perdida
            encontrado[k]=true;
        } else {
            if (encontrado[k]) { // se veia antes, pero ya no
                // Informar de DES-APARECER
                S3DX::AIVariable aArguments[1] ;
                aArguments[0].SetNumberValue( (float)(k) );
                S3DClient_SendEventToCurrentUser("aiMain","onOutId",1,(const void *)aArguments);
            }
            encontrado[k]=false;
        }
    }  // FIN - para cada posible marca
}



////////////////////////////  SERVER
void AppWindow::InitServer() {
	pClient = NULL;
	std::cout << "Iniciando server..." << std::endl;
	socket.Initialize();
	std::cout << "Activando puerto 6789..." << std::endl;
    //socket.Listen((const uint8 *)"127.0.0.1", 6789);
	socket.Listen(NULL, 6789); // NULL = localhost
	std::cout << "Esperando conexion..." << std::endl;
	if ((pClient = socket.Accept()) != NULL) {
        //------------------------------------------------------------------
        // Receive request from the client.
        //------------------------------------------------------------------
		std::cout << "Conexion establecida." << std::endl;
		std::cout << "SetNonBlocking: " << (pClient->SetNonblocking()) << std::endl;
		socket.Close();
    }
}

bool AppWindow::RecibirDatos() {
	if (pClient!=NULL && pClient->IsSocketValid()) {
        if (pClient->Receive(MAX_PACKET)>0) {// comprobar si tiene datos pendientes
			// echo back
			std::cout << "recibido: " << pClient->GetBytesReceived() << std::endl;
			S3DClient_SendEventToCurrentUser("aiMain","onContinuar",0,NULL);
			// pClient->Send((const uint8 *)pClient->GetData(), pClient->GetBytesReceived()); // echo
			return true;
        } else { // algun posible error en la conexion
			if (pClient->GetSocketError()==CSimpleSocket::SocketEwouldblock) {
				//std::cout << "no data: " << std::endl;
				return true; // no data, but no error
			} else {
				if (pClient->GetBytesReceived()==0) {
					std::cout << "conexion closed" << std::endl;
					//resetPantallas(); // si se cierrar la conexion, lanzar de nuevo Pantallas ?
					EndServer();
				}
				return false; // envio erroneo
			}
		}
	} else return false; // conexion no valida
}

bool AppWindow::EnviarDatos(unsigned char tecla) {
	if (pClient!=NULL && pClient->IsSocketValid()) {
		if (pClient->Send(&tecla,1)>0) { // envio correcto
			std::cout << "enviado: " << pClient->GetBytesSent() << "(" << tecla << ")" << std::endl;
			return true;
		} else {
			if (pClient->GetBytesSent()==0) {
				std::cout << "conexion closed (no send)" << std::endl;
				//resetPantallas(); // si se cierrar la conexion, lanzar de nuevo Pantallas ?
				EndServer();
			}
			return false; // envio erroneo
		}
	} else return false; // conexion no valida
}


void AppWindow::EndServer() {
	if (pClient!=NULL) {
		pClient->Close();
		delete pClient;
		pClient=NULL;
	}
	socket.Close();
}


void AppWindow::EndAR()
{
    arVideoCapStop();
    arVideoClose();
}
