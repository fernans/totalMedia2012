#include "AppWindow.h"
#include "../S3DClient/S3DClient_Wrapper.h"
#include "../S3DX/S3DXAIVariable.h"

#include <stdio.h>
#include <stdlib.h>

#include <AR/gsub.h>
#include <AR/video.h>
#include <AR/param.h>
#include <AR/ar.h>

#include "math/umatrix.h"
#include "math/matrix4.h"

#define FULLSCREEN_W 1360
#define FULLSCREEN_H  768

#define _PATT_NUM_ 15

/**************************************************  GENERAL ********************************************/

AppWindow::AppWindow(const char* label=0) : Fl_Window(320,90,label),
    btExit(240,60,40,20,"Exit"),
    btFullscreen(220,10,90,20,"FullScreen"),
    slConf(10,10,200,20,"Min.Conf."),
    slThreshold(10,50,200,20,"Binar.")
    /*
    intinput(10,10,100,20),
    copy_button(110,10,100,20,"copy to slider"),
    slider(10,35,300,20),
    down_button(50,60,50,20,"down"),
    up_button(150,60,50,20,"up"),
    //*/
{
    InitFLTK();
    InitShiva();
    InitAR();
    Fl::add_timeout(1.0, callback, this);
}

AppWindow::~AppWindow() {
    EndShiva();
    EndAR();
}

/***********************************************  FLTK  **********************************************/
void AppWindow::InitFLTK() {
        /*
    copy_button.callback(copy_callback,this);
    down_button.callback(down_callback,this);
    //*/
    btFullscreen.callback(btFullscreen_callback,this);

    slThreshold.callback(slThreshold_callback,this);
    slThreshold.type(FL_HOR_NICE_SLIDER);
    slThreshold.range(0,255);
    slThreshold.step(1);
    slThreshold.value(100);

    slConf.callback(slConf_callback,this);
    slConf.type(FL_HOR_NICE_SLIDER);
    slConf.range(0,1);
    slConf.step(0.1);
    slConf.value(0.4);

    btExit.callback(btExit_callback,this);
    end();
    this->make_current();
}

/***********************************************  SHIVA **********************************************/

void AppWindow::InitShiva() {
    if ( S3DClient_LoadDLL ( ) ) {
        if (S3DClient_Init ( "." )) {
            S3DClient_SetFullscreen( false ) ;
            S3DClient_SetClientType( S3DClient_Type_StandAlone ) ;
            //S3DClient_InstallCurrentUserEventHook( "TEST_SDK", "onMouseMove", MyMouseMoveCallback, NULL );
            //S3DClient_LoadPack( NULL, NULL, NULL );
            S3DClient_LoadPack( "file://S3DStartup.stk","file://main.stk", NULL); // "file://TEST_SDK.stk", NULL);
            std::cout << "Shiva DLL instalada\n";
            //std::cout << "   Shiva preload = " << tempPreload.char_str() << std::endl;
            //std::cout << "   Shiva visor   = " << tempPack.char_str() << std::endl;
            S3DClient_SetGraphicContainer( NULL, 0,0, FULLSCREEN_W,FULLSCREEN_H);
            S3DClient_SetInputContainer( NULL, 0,0, FULLSCREEN_W,FULLSCREEN_H);
            S3DClient_InstallCurrentUserEventHook( "aiMain", "onQuit", MyQuitCallback, this ) ;
        } else std::cout << "Error shivaINIT\n";
    } else std::cout << "Error shivaDLL\n";
}

void AppWindow::EndShiva() {
    // -SHIVA- desinstalar DLL
    S3DClient_Shutdown  ( ) ;
    S3DClient_FreeDLL   ( ) ;
}

void AppWindow::SetFullscreenShiva() {
    S3DClient_SetFullscreen( false ) ;
    S3DClient_SetGraphicContainer( NULL, 0,0, FULLSCREEN_W, FULLSCREEN_H);
    //S3DClient_SetInputContainer( NULL, 0,0, FULLSCREEN_W, FULLSCREEN_H);
}

void AppWindow::MyQuitCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData )
{
    //if ( _pArguments && ( _iArgumentCount == 10 ) )
    //const S3DX::AIVariable *pVariables = (const S3DX::AIVariable *)_pArguments ;
    //((AppWindow*)_pUserData);
    //AppWindow* THIS=((AppWindow*)_pUserData);
    S3DClient_SetFullscreen( false ) ;
    S3DClient_SetGraphicContainer( NULL, 0,0, 680, 383); //half
}

void AppWindow::PaintShiva()
{
    //HWND hWnd=(HWND)this->Shiva->GetHWND();
    //wxRect area=this->Shiva->GetRect();
    //S3DClient_SetGraphicContainer( hWnd,area.x,area.y,area.x+area.width,area.y+area.height) ;
    //S3DClient_SetInputContainer  ( hWnd,area.x,area.y,area.x+area.width,area.y+area.height) ;
    S3DClient_RunOneFrame();
    //event.Skip(true);
}



/***********************************************  AR TOOLKIT **********************************************/


void AppWindow::InitAR()
{
    //////////////////////////////////// config
    char *vconf = "Data/Fer_camera.xml"; //"Data\\WDM_camera_flipV.xml";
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
        "Data/number9.pat.txt",
        "Data/number10.pat.txt",
        "Data/number11.pat.txt",
        "Data/number12.pat.txt",
        "Data/number13.pat.txt",
        "Data/number14.pat.txt",
        "Data/number15.pat.txt"
        }; //"Data/patt.hiro";
    thresh=100;
    conf=0.4;

    ///////////////////////////////////////////////
    //int xsize, ysize;
    ARParam  cparam;

    ARParam  wparam;

    /* open the video path */
    if( arVideoOpen( vconf ) < 0 ) exit(0);
    /* find the size of the window */
    if( arVideoInqSize(&xsize, &ysize) < 0 ) exit(0);
    printf("Image size (x,y) = (%d,%d)\n", xsize, ysize);

    /* set the initial camera parameters */
    if( arParamLoad(cparam_name, 1, &wparam) < 0 ) {
        printf("Camera parameter load error !!\n");
        exit(0);
    }
    arParamChangeSize( &wparam, xsize, ysize, &cparam );
    arInitCparam( &cparam );
    printf("*** Camera Parameter ***\n");
    arParamDisp( &cparam );

    for (int i=0;i<patt_num;i++)
    if( (patt_id[i]=arLoadPatt(patt_name[i])) < 0 ) {
        printf("pattern load error !!\n");
        exit(0);
    }
    encontrado=false;
    /* open the graphics window */
    //argInit( &cparam, 1.0, 0, 0, 0, 0 );

    arVideoCapStart();
}


void AppWindow::UpdateAR() {
    ARUint8         *dataPtr;
    ARMarkerInfo    *marker_info;
    int             marker_num;
    int             j, k;
    int             patt_detected;

    /* grab a vide frame */
    if( (dataPtr = (ARUint8 *)arVideoGetImage()) == NULL ) {
        arUtilSleep(100);
        return;
    }

    ////////// TENEMOS IMAGEN

    /*
    //pasar a BW
    unsigned int tbw=0;
    ARUint8  *timg=dataPtr;
    for (int ty=0;ty<480;ty++)
        for (int tx=0;tx<640;tx++) {
            //tbw=(timg[0]+timg[1]+timg[2])/3;
            //tbw=timg[639-tx-3];
            //timg[0]=tbw;
            //tbw=timg[639-tx-2];
            //timg[1]=tbw;
            //tbw=timg[639-tx-1];
            //timg[2]=tbw;
            //timg[0]=timg[1]=timg[2]=tbw;
            //timg[0]=timg[2];
            //timg[2]=tbw;
            timg+=4;

        }
    //*/

    /* detect the markers in the video frame */
    if( arDetectMarker(dataPtr, thresh, &marker_info, &marker_num) < 0 ) {
        EndAR();
        exit(0);
    }
    //arDetectMarkerLite(dataPtr, thresh, &marker_info, &marker_num); //dataPtr
    //*
    // ----------------- MANDAR IMAGEN A SHIVA -------------------
    unsigned int h;
    unsigned char r,g,b,a;
    ARUint8  *img=dataPtr;
    h=S3DClient_GetPixelMapHandle("pmFondo");
    if (h>0) {
        S3DClient_LockPixelMap(h);
        for (int y=0;y<ysize;y++)
            for (int x=(xsize-1);x>=0;x--) {
                a=255;
                b=img[0];
                g=img[1];
                r=img[2];

                S3DClient_SetPixelMapPixel(h,x,y,r,g,b,a);
                img+=4;
            }
        S3DClient_UnlockPixelMap(h);
    }
//*/

    /////////// IR PIDIENDO SIGUIENTE FRAME
    arVideoCapNext();

    /* busca el marker encontrado (que corresponda con nuestro patt_id) con mayor Confidence */
    /*
    k = -1;
    for( j = 0; j < marker_num; j++ ) {
        if( patt_id == marker_info[j].id ) {
            if( k == -1 ) k = j;
            else if( marker_info[k].cf < marker_info[j].cf ) k = j;
        }
    }
    //*/
    // buscamos el marker encontrado con maxima confidence (y nos quedamos su indice)
    k = -1;
    for (j = 0; j < marker_num; j++ ) {
        if (k==-1) k=j;
        else if (marker_info[j].cf > marker_info[k].cf) k=j;
    }
    std::cout << "(" << marker_num << ")" << marker_info[k].id << " -> " << marker_info[k].cf << std::endl;

    if( k != -1 && marker_info[k].cf>=conf) {
        double patt_center[2];        //centro(2d) donde a encontrado el patrón
        patt_detected=marker_info[k].id;

        //std::cout << ">" << patt_detected << std::endl;
        //printf("cf=%f\n",marker_info[k].cf);
        /* get the transformation between the marker and the real camera */
        if (encontrado)
            arGetTransMatCont(&marker_info[k], patt_trans, patt_center, 0.8, patt_trans);
        else
            arGetTransMat(&marker_info[k], patt_center, 0.8, patt_trans);

        if (patt_detected>=0 && patt_detected<(_PATT_NUM_-1)) { //añadir -1 para que la ultima no detecte textura

            //informar de ID para cambio de textura (excepto con la ultima)
            S3DX::AIVariable aArguments[1] ;
            aArguments[0].SetNumberValue( patt_detected+1 );
            S3DClient_SendEventToCurrentUser("aiMain","onSetId",1,(const void *)aArguments);
            std::cout << "aiMain.onSetId (" << (patt_detected+1) << ")" << std::endl;

        } else if (patt_detected==(_PATT_NUM_-1)) {
        //informar de la posicion (solo con la ultima etiqueta - tracking)

            //pasar matriz AR (3x4) a completa (4x4)
            double mat[16];
            for (int i=0;i<3;i++) {
                for (int j=0;j<4;j++)
                    mat[4*j+i]=patt_trans[i][j];
            }
            for (int i=0;i<3;i++) mat[4*i+3]=5;
            mat[4*3+3]=1;

            Matrix *inmat=new Matrix(mat);
            UnMatrix unmat=inmat->unmatrix();
            //real rx;
            //rx=unmat[U_ROTATEX];
            //printf("-> %f\n",rx);
            //std::cout << unmat << std::endl;

            //unmatrix(inmat, mat);
            /////////////////////////// ENVIAR DATOS PARA DIBUJAR
            //printf("Confidence: %f\n",marker_info[k].cf);


            S3DX::AIVariable aArgumentsP [6] ;
            aArgumentsP[0].SetNumberValue( unmat[U_TRANSX]);
            aArgumentsP[1].SetNumberValue( unmat[U_TRANSY]);
            aArgumentsP[2].SetNumberValue( unmat[U_TRANSZ]);
            aArgumentsP[3].SetNumberValue( unmat[U_ROTATEX]*M_DEG_PI);
            aArgumentsP[4].SetNumberValue( unmat[U_ROTATEY]*M_DEG_PI);
            aArgumentsP[5].SetNumberValue( unmat[U_ROTATEZ]*M_DEG_PI);

            S3DClient_SendEventToCurrentUser("aiMain","onSetTrans",6,(const void *)aArgumentsP);
            std::cout << "aiMain.onSetTrans" << std::endl;
            //argSwapBuffers();
            encontrado=true;
        }
    } else encontrado=false;

}

void AppWindow::EndAR()
{
    arVideoCapStop();
    arVideoClose();
    //argCleanup();
}



