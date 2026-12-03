#include "config.h"

#include "tinyxml/tinyxml.h"

fConfig::fConfig() {
	loaded=false;

	vx[0]=-4; vy[0]=-4;
	vx[1]=4; vy[1]=4;
	vx[2]=4; vy[2]=-4;
	vx[3]=-4; vy[3]=4;
	vx[4]=0; vy[4]=0;

    cx[0]=0;   cy[0]=0;
    cx[1]=50;  cy[1]=0;
    cx[2]=100; cy[2]=0;

    cx[3]=0;   cy[3]=50;
    cx[4]=50;  cy[4]=50;
    cx[5]=100; cy[5]=50;

    cx[6]=0;   cy[6]=100;
    cx[7]=5;   cy[7]=100;
    cx[8]=100; cy[8]=100;

	sx=1.0f; sy=1.0f;
	ox=0; oy=0;
	sf=1.0f; sh=1.0f;

	kx=0.0f; ky=0.0f;
	uo=0.0f; uw=0.1f;

	matriz=new float[8*3*3];
	memset(matriz,0,sizeof(float)*8*3*3);
}

fConfig::~fConfig() {
}

// ********************* LOAD CONFIG FROM XML
void fConfig::loadConfig(std::string file) {
    TiXmlDocument doc(file.c_str());
	bool loadOkay = doc.LoadFile();
	if (loadOkay)
	{
	    TiXmlElement* root = doc.RootElement(); // <config />
	    std::string name;
	    std::string sValue;
	    int nValue;
	    float fValue;

	    for (TiXmlElement* current=root->FirstChildElement();current;current=current->NextSiblingElement()) {
            // para cada nodo
            std::string name = current->ValueStr();
/*
            if (name=="camera_config") {
                if ((current->QueryStringAttribute("url", &sValue))==TIXML_SUCCESS) videoConfigURL=sValue;
            } else if (name=="stk") {
                if ((current->QueryStringAttribute("pack", &sValue))==TIXML_SUCCESS) stkPack=sValue;
                if ((current->QueryStringAttribute("startup", &sValue))==TIXML_SUCCESS) stkStartup=sValue;
            } else if (name=="app") {
                if ((current->QueryStringAttribute("url", &sValue))==TIXML_SUCCESS) appUrl=sValue;
                else appUrl="";
            } else if (name=="camara") {
                if ((current->QueryIntAttribute("id", &nValue))==TIXML_SUCCESS) camNumber=nValue;
                if ((current->QueryIntAttribute("width", &nValue))==TIXML_SUCCESS) camW=nValue;
                if ((current->QueryIntAttribute("height", &nValue))==TIXML_SUCCESS) camH=nValue;
                if ((current->QueryIntAttribute("fps", &nValue))==TIXML_SUCCESS) camFPS=nValue;
            } else if (name=="blob") {
                if ((current->QueryIntAttribute("brillantes", &nValue))==TIXML_SUCCESS) brillantes=nValue;
                if ((current->QueryIntAttribute("area", &nValue))==TIXML_SUCCESS) minArea=nValue;
                if ((current->QueryIntAttribute("saltoT", &nValue))==TIXML_SUCCESS) saltoT=nValue;
                if ((current->QueryIntAttribute("mediaT", &nValue))==TIXML_SUCCESS) mediaT=nValue;
                if ((current->QueryIntAttribute("Hmin", &nValue))==TIXML_SUCCESS) HSVmin[0]=nValue;
                if ((current->QueryIntAttribute("Hmax", &nValue))==TIXML_SUCCESS) HSVmax[0]=nValue;
                if ((current->QueryIntAttribute("Smin", &nValue))==TIXML_SUCCESS) HSVmin[1]=nValue;
                if ((current->QueryIntAttribute("Smax", &nValue))==TIXML_SUCCESS) HSVmax[1]=nValue;
                if ((current->QueryIntAttribute("Vmin", &nValue))==TIXML_SUCCESS) HSVmin[2]=nValue;
                if ((current->QueryIntAttribute("Vmax", &nValue))==TIXML_SUCCESS) HSVmax[2]=nValue;
            } else 
//*/
			if (name=="vista") {
                if ((current->QueryFloatAttribute("v1x", &fValue))==TIXML_SUCCESS) vx[0]=fValue;
                if ((current->QueryFloatAttribute("v1y", &fValue))==TIXML_SUCCESS) vy[0]=fValue;
                if ((current->QueryFloatAttribute("v2x", &fValue))==TIXML_SUCCESS) vx[1]=fValue;
                if ((current->QueryFloatAttribute("v2y", &fValue))==TIXML_SUCCESS) vy[1]=fValue;
                if ((current->QueryFloatAttribute("v3x", &fValue))==TIXML_SUCCESS) vx[2]=fValue;
                if ((current->QueryFloatAttribute("v3y", &fValue))==TIXML_SUCCESS) vy[2]=fValue;
                if ((current->QueryFloatAttribute("v4x", &fValue))==TIXML_SUCCESS) vx[3]=fValue;
                if ((current->QueryFloatAttribute("v4y", &fValue))==TIXML_SUCCESS) vy[3]=fValue;
				if ((current->QueryFloatAttribute("v5x", &fValue))==TIXML_SUCCESS) vx[4]=fValue;
                if ((current->QueryFloatAttribute("v5y", &fValue))==TIXML_SUCCESS) vy[4]=fValue;

				if ((current->QueryFloatAttribute("sx", &fValue))==TIXML_SUCCESS) sx=fValue;
				if ((current->QueryFloatAttribute("sy", &fValue))==TIXML_SUCCESS) sy=fValue;

				if ((current->QueryFloatAttribute("ox", &fValue))==TIXML_SUCCESS) ox=fValue;
				if ((current->QueryFloatAttribute("oy", &fValue))==TIXML_SUCCESS) oy=fValue;

				if ((current->QueryFloatAttribute("sf", &fValue))==TIXML_SUCCESS) sf=fValue;
				if ((current->QueryFloatAttribute("sh", &fValue))==TIXML_SUCCESS) sh=fValue;
//*/
            } else if (name=="calibracion") {
                if ((current->QueryFloatAttribute("c1x", &fValue))==TIXML_SUCCESS) cx[0]=fValue;
                if ((current->QueryFloatAttribute("c1y", &fValue))==TIXML_SUCCESS) cy[0]=fValue;
                if ((current->QueryFloatAttribute("c2x", &fValue))==TIXML_SUCCESS) cx[1]=fValue;
                if ((current->QueryFloatAttribute("c2y", &fValue))==TIXML_SUCCESS) cy[1]=fValue;
                if ((current->QueryFloatAttribute("c3x", &fValue))==TIXML_SUCCESS) cx[2]=fValue;
                if ((current->QueryFloatAttribute("c3y", &fValue))==TIXML_SUCCESS) cy[2]=fValue;
                if ((current->QueryFloatAttribute("c4x", &fValue))==TIXML_SUCCESS) cx[3]=fValue;
                if ((current->QueryFloatAttribute("c4y", &fValue))==TIXML_SUCCESS) cy[3]=fValue;
                if ((current->QueryFloatAttribute("c5x", &fValue))==TIXML_SUCCESS) cx[4]=fValue;
                if ((current->QueryFloatAttribute("c5y", &fValue))==TIXML_SUCCESS) cy[4]=fValue;
                if ((current->QueryFloatAttribute("c6x", &fValue))==TIXML_SUCCESS) cx[5]=fValue;
                if ((current->QueryFloatAttribute("c6y", &fValue))==TIXML_SUCCESS) cy[5]=fValue;
                if ((current->QueryFloatAttribute("c7x", &fValue))==TIXML_SUCCESS) cx[6]=fValue;
                if ((current->QueryFloatAttribute("c7y", &fValue))==TIXML_SUCCESS) cy[6]=fValue;
                if ((current->QueryFloatAttribute("c8x", &fValue))==TIXML_SUCCESS) cx[7]=fValue;
                if ((current->QueryFloatAttribute("c8y", &fValue))==TIXML_SUCCESS) cy[7]=fValue;
                if ((current->QueryFloatAttribute("c9x", &fValue))==TIXML_SUCCESS) cx[8]=fValue;
                if ((current->QueryFloatAttribute("c9y", &fValue))==TIXML_SUCCESS) cy[8]=fValue;

				if ((current->QueryFloatAttribute("kx", &fValue))==TIXML_SUCCESS) kx=fValue;
				if ((current->QueryFloatAttribute("ky", &fValue))==TIXML_SUCCESS) ky=fValue;

				if ((current->QueryFloatAttribute("uo", &fValue))==TIXML_SUCCESS) uo=fValue;
				if ((current->QueryFloatAttribute("uw", &fValue))==TIXML_SUCCESS) uw=fValue;
/*
            } else if (name=="mascara") {
                std::cout << "Nodo 'mascara' reconocido, pero ignorado." << std::endl;
                if ((current->QueryStringAttribute("url", &sValue))==TIXML_SUCCESS) mascaraUrl=sValue;
//*/
            }
	    }
		loaded=true;
		std::cout << "LOAD: " << std::endl;
		verbose();
	} else {
		loaded=false;
		std::cout << "Error abriendo el archivo XML!" << std::endl;
	}
}

// ********************* SAVE CONFIG FROM XML
void fConfig::saveConfig(std::string file) {
    TiXmlDocument doc;

    	// Make xml: <?xml ..><Hello>World</Hello>

	TiXmlElement *root = new TiXmlElement( "config" );

/*
    TiXmlElement *cameraConfig = new TiXmlElement("camera_config");
    cameraConfig->SetAttribute("url", videoConfigURL);
    root->LinkEndChild( cameraConfig );

	TiXmlElement *stk = new TiXmlElement( "stk" );
	stk->SetAttribute("pack",stkPack);
	stk->SetAttribute("startup",stkStartup);
    root->LinkEndChild( stk );

    TiXmlElement *camara = new TiXmlElement( "camara" );
    camara->SetAttribute( "id", camNumber);
    camara->SetAttribute( "width", camW );
    camara->SetAttribute( "height", camH );
    camara->SetAttribute( "fps", camFPS );
    root->LinkEndChild( camara );

    TiXmlElement *blob = new TiXmlElement( "blob" );
    blob->SetAttribute( "area", minArea );
    blob->SetAttribute( "brillantes", brillantes );
    blob->SetAttribute( "saltoT", saltoT );
    blob->SetAttribute( "mediaT", mediaT );
    blob->SetAttribute( "Hmin", HSVmin[0] );
    blob->SetAttribute( "Hmax", HSVmax[0] );
    blob->SetAttribute( "Smin", HSVmin[1] );
    blob->SetAttribute( "Smax", HSVmax[1] );
    blob->SetAttribute( "Vmin", HSVmin[2] );
    blob->SetAttribute( "Vmax", HSVmax[2] );
    root->LinkEndChild( blob );
//*/

    TiXmlElement *vista = new TiXmlElement( "vista" );
    vista->SetDoubleAttribute( "v1x", vx[0] );
    vista->SetDoubleAttribute( "v1y", vy[0] );
    vista->SetDoubleAttribute( "v2x", vx[1] );
    vista->SetDoubleAttribute( "v2y", vy[1] );
	vista->SetDoubleAttribute( "v3x", vx[2] );
    vista->SetDoubleAttribute( "v3y", vy[2] );
    vista->SetDoubleAttribute( "v4x", vx[3] );
    vista->SetDoubleAttribute( "v4y", vy[3] );
	vista->SetDoubleAttribute( "v5x", vx[4] );
    vista->SetDoubleAttribute( "v5y", vy[4] );
	vista->SetDoubleAttribute( "sx", sx );
    vista->SetDoubleAttribute( "sy", sy );
	vista->SetDoubleAttribute( "ox", ox );
    vista->SetDoubleAttribute( "oy", oy );
	vista->SetDoubleAttribute( "sf", sf );
	vista->SetDoubleAttribute( "sh", sh );
    root->LinkEndChild( vista );

    TiXmlElement *calibracion = new TiXmlElement( "calibracion" );
    calibracion->SetDoubleAttribute( "c1x", cx[0] );
    calibracion->SetDoubleAttribute( "c1y", cy[0] );
    calibracion->SetDoubleAttribute( "c2x", cx[1] );
    calibracion->SetDoubleAttribute( "c2y", cy[1] );
    calibracion->SetDoubleAttribute( "c3x", cx[2] );
    calibracion->SetDoubleAttribute( "c3y", cy[2] );
    calibracion->SetDoubleAttribute( "c4x", cx[3] );
    calibracion->SetDoubleAttribute( "c4y", cy[3] );
    calibracion->SetDoubleAttribute( "c5x", cx[4] );
    calibracion->SetDoubleAttribute( "c5y", cy[4] );
    calibracion->SetDoubleAttribute( "c6x", cx[5] );
    calibracion->SetDoubleAttribute( "c6y", cy[5] );
    calibracion->SetDoubleAttribute( "c7x", cx[6] );
    calibracion->SetDoubleAttribute( "c7y", cy[6] );
    calibracion->SetDoubleAttribute( "c8x", cx[7] );
    calibracion->SetDoubleAttribute( "c8y", cy[7] );
    calibracion->SetDoubleAttribute( "c9x", cx[8] );
    calibracion->SetDoubleAttribute( "c9y", cy[8] );
	calibracion->SetDoubleAttribute( "kx", kx );
    calibracion->SetDoubleAttribute( "ky", ky );
	calibracion->SetDoubleAttribute( "uo", uo );
    calibracion->SetDoubleAttribute( "uw", uw );
    root->LinkEndChild( calibracion );

/*
    if (appUrl.length()>0) {
        TiXmlElement *applicacion = new TiXmlElement( "app" );
        applicacion->SetAttribute("url", appUrl);
        root->LinkEndChild( applicacion );
    }
//*/

    doc.LinkEndChild( root );
    doc.SaveFile(file);

	std::cout << "SAVE: " << std::endl;
	verbose();
}


void fConfig::verbose() {
	std::cout << "----------------------- fConfig ------------------------" << std::endl;
	std::cout << "c1x = " << cx[0] << "          c1y = " << cy[0] << std::endl;
	std::cout << "c2x = " << cx[1] << "          c2y = " << cy[1] << std::endl;
	std::cout << "c3x = " << cx[2] << "          c3y = " << cy[2] << std::endl;
	std::cout << "c4x = " << cx[3] << "          c4y = " << cy[3] << std::endl;
	std::cout << "c5x = " << cx[4] << "          c5y = " << cy[4] << std::endl;
	std::cout << "c6x = " << cx[5] << "          c6y = " << cy[5] << std::endl;
	std::cout << "c7x = " << cx[6] << "          c7y = " << cy[6] << std::endl;
	std::cout << "c8x = " << cx[7] << "          c8y = " << cy[7] << std::endl;
	std::cout << "c9x = " << cx[8] << "          c9y = " << cy[8] << std::endl;
	std::cout << "Rx = " << kx << "            Ry = " << ky << std::endl;
	std::cout << "Uo = " << uo << "            Uw = " << uw << std::endl;
	std::cout << "Sx = " << sx << "            Sy = " << sy << std::endl;
	std::cout << "Sf = " << sf << "            Sh = " << sh << std::endl;
	std::cout << "Oy = " << oy << "            Ox = " << ox << std::endl;
	std::cout << "-------------------------------------------------------" << std::endl;

}
