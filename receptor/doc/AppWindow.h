#ifndef __APPWINDOW_H__
#define __APPWINDOW_H__

#include "config.h"

#include <FL/Fl.H>
#include <FL/Fl_Window.H>
#include <FL/Fl_Box.H>
#include <FL/Fl_Int_Input.H>
#include <FL/Fl_Button.H>
#include <FL/Fl_Value_Slider.H>

#include <AR/ar.h>

#include <iostream>

#include "clsocket\PassiveSocket.h"
#define MAX_PACKET 4096 

#define TRACE(a) printf(a);printf("\n");

#define _PATT_NUM_ 9

class AppWindow : public Fl_Window {
  /////////////////////////////////////// FL_TK
  Fl_Button btExit;
  Fl_Button btFullscreen;

  static void btExit_callback(Fl_Widget*, void* v) {
      AppWindow* _this=((AppWindow*)v);
      _this->hide();
  }

  static void btFullscreen_callback(Fl_Widget*, void* v) {
      AppWindow* _this=((AppWindow*)v);
      _this->SetFullscreenShiva();
  }

  static void callback(void* v) {
      AppWindow* _this=((AppWindow*)v);
      _this->UpdateAR();
      _this->PaintShiva();
	  _this->RecibirDatos();
      Fl::repeat_timeout(0.008f, callback, v); // 125 fps (y si puede... por que no?)
    }

 void InitFLTK();

public:
	void InitAll();
	void resetPantallas();

  ////////////////////////////////////////// SHIVA
  void InitShiva();
  void EndShiva();
  void PaintShiva();
  void SetFullscreenShiva();
  static void MyQuitCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData );
  static void MyInitCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData );
  static void MySetCalibrationCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData );
  void EnviarCalibracion();
  static void MySetConfigCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData );
  static void MySaveConfigCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData );
  static void MySaveConfigFinalCallback ( unsigned char _iArgumentCount, const void *_pArguments, void *_pUserData );
  static void MyEnviarTecla( unsigned char _iArgumenbtCount, const void *_pArguments, void *_pUserData );
  ///////////////////////////////////////// ARTOOLKIT

  int             thresh;
  float           conf;
  int             xsize, ysize;
  static const int          patt_width = 80;
  ARUint8       *imgB;

  int    patt_id[10];               //Id de nuestro patron a buscar
  bool   encontrado[_PATT_NUM_];     // si la etiqueta N fué encontrada en el ultimo frame
  double patt_trans[_PATT_NUM_][3][4];      //TMatrix

  fConfig config;
  bool calibrando;

  unsigned char* mascara;	// mascara en la imagen de entrada (recorte segun calibracion)

  void InitAR();
  void UpdateAR();
  void EndAR();

  ///////////////////////////////////// GENERAL
public:

  AppWindow(const char*);
  ~AppWindow();

  ////////////////////// TAMANYO
  int FULLSCREEN_W;	// 1920	
  int FULLSCREEN_H;	// 1200*2
  int FULLSCREEN_X; // 0
  int FULLSCREEN_Y; // 0

  ////////////////////// SOCKET SERVER
  void InitServer();
  void EndServer();
  bool RecibirDatos();
  bool EnviarDatos(unsigned char tecla);
  CPassiveSocket socket;
  CActiveSocket *pClient;
};

#endif
