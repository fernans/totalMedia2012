#include "AppWindow.h"

int main (int argc, char ** argv)
{
  AppWindow window1("Control");
  std::cout << "params(" << argc << "): " << std::endl;
  for (int i=0;i<argc;i++) std::cout << argv[i] << std::endl;
  std::cout << "-----" << std::endl;
  if (argc>1) window1.FULLSCREEN_X=atoi(argv[1]); // pos X
  if (argc>2) window1.FULLSCREEN_Y=atoi(argv[2]); // pos Y
  if (argc>3) window1.FULLSCREEN_W=atoi(argv[3]); // ancho W
  if (argc>4) window1.FULLSCREEN_H=atoi(argv[4]); // alto H
  argc=0; argv=NULL; // no pasar argumentos al resto de modulos (FLTK, ARToolkit)
  window1.InitAll();
  window1.show(argc,argv);
  Fl::run();
  return 0;
}
