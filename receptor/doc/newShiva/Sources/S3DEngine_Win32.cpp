
#include "windows.h"
#include "S3DClient_Wrapper.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

//-----------------------------------------------------------------------------

#define S3DClient_k_DefaultApplicationPack      "main.stk"
#define S3DClient_k_DefaultStartupPack         	"S3DStartup.stk"
#define S3DClient_k_DefaultOptionsPack         	"S3DOptions.stk"
#define S3DClient_k_DefaultConfigFile       	"S3DClient.cfg"
#define S3DClient_k_DefaultApplicationName  	"S3DEngine"

#define S3DClient_k_RootEngineFolder_Windows    (getenv("LOCALAPPDATA")?getenv("LOCALAPPDATA"):getenv("APPDATA"))
#define S3DClient_k_EngineFolder_Windows        "/Stonetrip/Player/"

#define S3DClient_k_Mode_Normal                 0
#define S3DClient_k_Mode_Options                1
#define S3DClient_k_Mode_About                  2


//-----------------------------------------------------------------------------
//  Variables
//-----------------------------------------------------------------------------
int  iSleepTime             = 0 ;
bool bWantStop              = false ;
HWND hEngineWindow          = NULL  ;
bool bWasInFullscreen       = false ;
int  iSwitchCount           = 3 ;
int  iSwitchGuard           = 0 ;
bool bFullscreenHasChanged  = false ;
bool bFullscreenHasChangedTo= false ;

//-----------------------------------------------------------------------------

void GetConfigParam	 (  FILE * 			_pFile											,
                        unsigned long & _iS3DClientOptions_Width                        ,
                        unsigned long & _iS3DClientOptions_Height                       ,
                        unsigned long & _iS3DClientOptions_FullWidth                    ,
                        unsigned long & _iS3DClientOptions_FullHeight                   ,
                        bool &          _bS3DClientOptions_FullScreen                   ,
                        char *          _sWorkDirectory                                 )
{
    char sCurrentLine [1024] ;
    char sKey   [512] ;
    char sValue [512] ;
    char cCurrentChar  ;
    int  iCurrentCarret =0 ;

    while(fscanf(_pFile, "%c", &cCurrentChar) != EOF )
    {
        if ( (cCurrentChar=='\n') && (iCurrentCarret>0))
        {
            sCurrentLine[iCurrentCarret] = '\0';

            if ( (sCurrentLine[0]!='[') )
            {
                char* pSeparator = strchr (sCurrentLine, '=');
                if ( pSeparator != NULL )
                {
                    unsigned long iSeparator = ((unsigned long)pSeparator) - ((unsigned long)sCurrentLine);
                    strncpy (sKey,   sCurrentLine, iSeparator);   sKey[iSeparator] = '\0';
                    strncpy (sValue, &sCurrentLine[iSeparator+1], iCurrentCarret-iSeparator);
                    if ( strcmp (sKey, "Fullscreen") == 0 )
                    {
                        _bS3DClientOptions_FullScreen = (strcmp (sValue, "1") == 0 );
                    }
                    else
                    if ( strcmp (sKey, "WindowResWidth") == 0 )
                    {
                        int iValue=  atoi (sValue) ;
                        if ( iValue > 0)
                            _iS3DClientOptions_Width = iValue ;
                    }
                    else
                    if ( strcmp (sKey, "WindowResHeight") == 0 )
                    {
                        int iValue=  atoi (sValue) ;
                        if ( iValue > 0)
                            _iS3DClientOptions_Height = iValue ;
                    }
                    else
                    if ( strcmp (sKey, "ResWidth") == 0 )
                    {
                        int iValue=  atoi (sValue) ;
                        if ( iValue > 0)
                            _iS3DClientOptions_FullWidth = iValue ;
                    }
                    else
                    if ( strcmp (sKey, "ResHeight") == 0 )
                    {
                        int iValue=  atoi (sValue) ;
                        if ( iValue > 0)
                            _iS3DClientOptions_FullHeight = iValue;
                    }
                    else
                    if ( strcmp (sKey, "WorkingDirectory") == 0 )
                    {
                        strcpy ( _sWorkDirectory, sValue) ;
                    }
                    else
                    if ( strcmp (sKey, "UserWorkingDirectory") == 0 )
                    {
                        if ( getenv ( "LOCALAPPDATA" ) )
                            strcpy ( _sWorkDirectory, (const char*)getenv ( "LOCALAPPDATA" ) ) ;
                        else if ( getenv ( "APPDATA" ) )
                            strcpy ( _sWorkDirectory, (const char*)getenv ( "APPDATA" ) ) ;
                        else
                            strcpy ( _sWorkDirectory, "." ) ;
                        strcat ( _sWorkDirectory, (const char*)sValue ) ;
                    }
                }
            }
            iCurrentCarret = 0;
        }
        else
        {
            sCurrentLine[iCurrentCarret] = cCurrentChar;
            iCurrentCarret++ ;
        }
    }

}
//-----------------------------------------------------------------------------
LRESULT __Ston3DWndProc(HWND hWnd, UINT Msg, WPARAM wParam, LPARAM lParam)
{
    if ( Msg == WM_ERASEBKGND  )
    {
        return 1 ;
    }
    if ( (iSwitchGuard == 0) && ! S3DClient_Stopped ( ) && !bWantStop )
    {
        iSwitchGuard ++ ;
        if (  Msg == WM_ACTIVATE  )
        {
            if  ( wParam == WA_INACTIVE )
            {
                bWasInFullscreen   = S3DClient_IsFullScreen ( ) ;

                if ( bWasInFullscreen )
                {
                    //to avoid pause during script execution and to avoid pause/unpause in the same frame
                    if ( bFullscreenHasChanged )
                    {
                        bFullscreenHasChanged   =  false ;
                        bFullscreenHasChangedTo =  false ;
                    }
                    else
                    {
                        bFullscreenHasChanged   =  true ;
                        bFullscreenHasChangedTo =  false ;
                    }
                    iSwitchCount = 3 ;
                }
            }
            else if ( bWasInFullscreen )
            {
                //to avoid pause during script execution and to avoid pause/unpause in the same frame

                if ( bFullscreenHasChanged )
                {
                    bFullscreenHasChanged   =  false ;
                    bFullscreenHasChangedTo =  false ;
                }
                else
                {
                    bFullscreenHasChanged   =  true ;
                    bFullscreenHasChangedTo =  true ;
                }
                iSwitchCount = 3 ;
            }
        }
        else if (Msg == WM_SIZE )
        {
            RECT rcWindow;
            GetClientRect                   ( hEngineWindow, &rcWindow);
            S3DClient_SetInputContainer     ( hEngineWindow ,rcWindow.left,  rcWindow.top, rcWindow.right, rcWindow.bottom ) ;
            S3DClient_SetGraphicContainer   ( hEngineWindow ,rcWindow.left,  rcWindow.top, rcWindow.right, rcWindow.bottom ) ;
        }
        iSwitchGuard -- ;
    }
    if ((Msg == WM_CLOSE ) || (Msg == WM_DESTROY ) )
    {
        bWantStop= true ;
    }
    return DefWindowProc ( hWnd, Msg, wParam, lParam ) ;
}



//-----------------------------------------------------------------------------

bool CreateWin32Window ( HINSTANCE _hInstance, int _iWidth, int _iHeight, const char * pName, bool bResizable )
{
    //
    // Create the window class
    //
    WNDCLASS oWndClass ;

    oWndClass.style			= CS_HREDRAW | CS_VREDRAW | CS_OWNDC ;
    oWndClass.lpfnWndProc	= (WNDPROC)__Ston3DWndProc ;
    oWndClass.cbClsExtra	= 0 ;
    oWndClass.cbWndExtra	= 0 ;
    oWndClass.hInstance		= GetModuleHandle ( NULL ) ;
    oWndClass.hIcon			= NULL ;
    oWndClass.hCursor		= NULL ;
    oWndClass.hbrBackground	= NULL ;
    oWndClass.lpszMenuName	= NULL ;
    oWndClass.lpszClassName	= "S3DEngine" ;

    if ( ! RegisterClass ( &oWndClass ) )
    {
        return false ;
    }
    DWORD iExStyle = WS_EX_APPWINDOW ;

    DWORD iStyle   = WS_SYSMENU 	|
        (bResizable?WS_SIZEBOX:0)   |
        WS_OVERLAPPED          |
        WS_CAPTION             |
        WS_MINIMIZEBOX         |
        WS_MAXIMIZEBOX         |
        WS_CLIPSIBLINGS        |
        WS_CLIPCHILDREN        ;

    DWORD iScreenWidth  =  0 ;
    DWORD iScreenHeight =  0 ;
    RECT oRect ;
    if ( GetWindowRect ( GetDesktopWindow ( ), &oRect ) )
    {
        iScreenWidth = oRect.right ;
        iScreenHeight = oRect.bottom ;
    }

    // Create The Window
    if ((_iWidth>0) && (_iHeight>0))
    {
        hEngineWindow =   CreateWindowEx (
								iExStyle,                     // Extended style
					            "S3DEngine",                  // Class name
					            pName,                        // Window name
					            iStyle,                       // Style
					            (iScreenWidth-_iWidth)/2  ,   // X Position
					            (iScreenHeight-_iHeight)/2,   // Y Position
					            _iWidth,                      // X Size
					            _iHeight,                     // Y Size
					            NULL,                         // No Parent
					            NULL,                         // No Menu
					            _hInstance,                   // Module instance
					            NULL ) ;                      // Dont Pass Anything To WM_CREATE
    }
    else
    {
        hEngineWindow =   CreateWindowEx (
								iExStyle, 			// Extended style
					            "S3DEngine",        // Class name
					            pName,              // Window name
					            iStyle,             // Style
					            iScreenWidth/4 ,    // X Position
					            iScreenHeight/4,    // Y Position
					            iScreenWidth/2 ,    // X Size
					            iScreenHeight/2,    // Y Size
					            NULL,               // No Parent
					            NULL,               // No Menu
					            _hInstance,         // Module instance
					            NULL ) ;            // Dont Pass Anything To WM_CREATE
    }
    if ( hEngineWindow == NULL )
    {
        return false ;
    }
    if ( GetClientRect ( hEngineWindow, &oRect ) )
    {
        if ((_iWidth>0) && (_iHeight>0))
        {
            if ( (oRect.right - oRect.left !=  _iWidth) && (oRect.bottom - oRect.top !=  _iHeight ))
            {
                int iMissingWidth = (oRect.right - oRect.left) - _iWidth;
                int iMissingHeight= (oRect.bottom - oRect.top) - _iHeight;
                GetWindowRect ( hEngineWindow, &oRect );
                SetWindowPos( hEngineWindow, NULL, 0, 0, (oRect.right - oRect.left) - iMissingWidth, (oRect.bottom - oRect.top) - iMissingHeight, SWP_FRAMECHANGED | SWP_NOMOVE | SWP_NOZORDER );
            }
        }
    }

    S3DClient_SetInputContainer     ( hEngineWindow , oRect.left, oRect.top, oRect.right, oRect.bottom ) ;
    S3DClient_SetGraphicContainer   ( hEngineWindow , oRect.left, oRect.top, oRect.right, oRect.bottom ) ;
    ShowWindow          ( hEngineWindow, SW_SHOW ) ;
    SetForegroundWindow ( hEngineWindow ) ;
    SetFocus            ( hEngineWindow ) ;

    return true ;
}

//-----------------------------------------------------------------------------

bool FlushWin32Messages (  )
{
    MSG oMsg ;

    if ( PeekMessage ( &oMsg, hEngineWindow, 0, 0, PM_NOREMOVE ) )
    {
        if ( GetMessage ( &oMsg, hEngineWindow, 0, 0 ) )
        {
            TranslateMessage( &oMsg ) ;
            DispatchMessage ( &oMsg ) ;
            return true ;
        }
    }
    return false ;
}

//-----------------------------------------------------------------------------

void SwitchFullscreen ( )
{
    if ( iSwitchGuard == 0 && ! S3DClient_Stopped ( ) && !bWantStop )
    {
        iSwitchGuard ++ ;

        if  (  ! bFullscreenHasChangedTo )
        {
            if(  bWasInFullscreen )
            {
                S3DClient_SetFullscreen ( false );
            }
            S3DClient_SetGraphicContainer   ( hEngineWindow , 0, 0, 0, 0 ) ;
            ::ShowWindow( hEngineWindow, SW_SHOWMINNOACTIVE ) ;
            S3DClient_Pause ( true );
            iSleepTime = 100;
        }
        else
        {
            if ( bWasInFullscreen )
            {
                ::ShowWindow( hEngineWindow, SW_RESTORE ) ;
                if ( S3DClient_IsFullScreen ( ) )
                {
                    S3DClient_SetFullscreen ( false);
                }
                S3DClient_SetFullscreen ( true );
            }
            else
            {
                ::ShowWindow( hEngineWindow, SW_SHOWNORMAL ) ;
                RECT rcWindow;
                GetClientRect                   ( hEngineWindow, &rcWindow);
                S3DClient_SetInputContainer     ( hEngineWindow ,rcWindow.left,  rcWindow.top, rcWindow.right, rcWindow.bottom ) ;
                S3DClient_SetGraphicContainer   ( hEngineWindow ,rcWindow.left,  rcWindow.top, rcWindow.right, rcWindow.bottom ) ;
            }
            S3DClient_Pause ( false );
            iSleepTime = 0 ;
        }
        bFullscreenHasChanged   =  false ;
        iSwitchGuard  -- ;
    }
}

//-----------------------------------------------------------------------------

//#include <crtdbg.h>

int WINAPI WinMain(
                   HINSTANCE hInstance,
                   HINSTANCE hPrevInstance,
                   LPSTR lpCmdLine,
                   int nCmdShow
                   )
{
    //_CrtSetBreakAlloc(298541);


    //::MessageBox (NULL, lpCmdLine, "Command Line", MB_OK);
    //Options
    unsigned long iS3DClientOptions_Width       = 0 ;
    unsigned long iS3DClientOptions_Height      = 0 ;
    unsigned long iS3DClientOptions_FullWidth   = 0 ;
    unsigned long iS3DClientOptions_FullHeight  = 0 ;

    bool 		  bS3DClientOptions_FullScreen  = true ;
    int  		  iRunMode                      = false ;

		  char sWorkDirectory [1024]            = "" ;
		  char	  sApplicationPack[1024]        = S3DClient_k_DefaultApplicationPack ;
    const char *  sLoadingPack                  = S3DClient_k_DefaultStartupPack ;
    const char *  sConfigXml                    = NULL ;
	FILE *        pTestFile 					= NULL ;


    FILE * pConfigFile = NULL ;
    char sConfigFileName [1024] ;
    strcpy( sConfigFileName, "./" );
    strcat( sConfigFileName, S3DClient_k_DefaultConfigFile );
    pConfigFile = fopen ( sConfigFileName, "r" );
    if ( pConfigFile == NULL )
    {
        strcpy( sConfigFileName, S3DClient_k_RootEngineFolder_Windows );
        strcat( sConfigFileName, S3DClient_k_EngineFolder_Windows     );
        strcat( sConfigFileName, S3DClient_k_DefaultConfigFile );
        pConfigFile = fopen ( sConfigFileName, "r" );
    }
    if ( pConfigFile )
    {
        GetConfigParam ( pConfigFile ,iS3DClientOptions_Width , iS3DClientOptions_Height, iS3DClientOptions_FullWidth , iS3DClientOptions_FullHeight, bS3DClientOptions_FullScreen, sWorkDirectory ) ;
        fclose ( pConfigFile );
    }
    if ( sWorkDirectory )
    {
        strcpy( sConfigFileName, sWorkDirectory );
        strcat( sConfigFileName, "/" );
        strcat( sConfigFileName, S3DClient_k_DefaultConfigFile );
        pConfigFile = fopen ( sConfigFileName, "r" );
        if ( pConfigFile )
        {
            GetConfigParam ( pConfigFile ,iS3DClientOptions_Width , iS3DClientOptions_Height, iS3DClientOptions_FullWidth , iS3DClientOptions_FullHeight, bS3DClientOptions_FullScreen, sWorkDirectory ) ;
            fclose ( pConfigFile );
        }
    }

	iRunMode = S3DClient_k_Mode_Normal ;
	if ( strstr ( lpCmdLine, "--options" ) != NULL )
	{
		iRunMode = S3DClient_k_Mode_Options ;
		sprintf (sApplicationPack, "file://%s", S3DClient_k_DefaultOptionsPack);
	}
	else
	if ( strstr ( lpCmdLine, "--about"   ) != NULL )
	{
		iRunMode = S3DClient_k_Mode_About ;
		sprintf (sApplicationPack, "file://%s", S3DClient_k_DefaultOptionsPack);
	}
	if ( strstr ( lpCmdLine, ".stk"   ) != NULL )
	{
		char	  sCommandLinePack[1024]="";
		if ( lpCmdLine[0]=='\"' )
		{
			strncpy ( sCommandLinePack , &lpCmdLine[1], strlen (lpCmdLine)-2  );
		}
		else
		{
			strcpy (sCommandLinePack, lpCmdLine );
		}
		if( sCommandLinePack ) { pTestFile = fopen ( sCommandLinePack, "r" ); if ( pTestFile == NULL ) strcpy (sCommandLinePack, S3DClient_k_DefaultApplicationPack); else fclose ( pTestFile ); }
		sprintf (sApplicationPack, "file://%s", sCommandLinePack );
	}
	else
	{
		sprintf (sApplicationPack, "file://%s", S3DClient_k_DefaultApplicationPack);
	}

    if( sLoadingPack ) { pTestFile = fopen ( sLoadingPack, "r" ); if ( pTestFile == NULL ) sLoadingPack = NULL ; else fclose ( pTestFile ); }
    if( sConfigXml   ) { pTestFile = fopen ( sConfigXml  , "r" ); if ( pTestFile == NULL ) sConfigXml   = NULL ; else fclose ( pTestFile ); }

    //char * sTitle = _strdup (max ( sApplicationPack, max (strrchr ( sApplicationPack, '\\')+1, strrchr ( sApplicationPack, '/')+1)) ) ;
	char * sTitleToCopy = (max ( sApplicationPack, max (strrchr ( sApplicationPack, '\\')+1, strrchr ( sApplicationPack, '/')+1)) ) ;
    char * sTitle		= (char*)malloc  ( sizeof ( char ) * ( strlen ( sTitleToCopy )+1) );
    strcpy ( sTitle, sTitleToCopy);

    if ( sTitle )
    {
        int len = strlen (sTitle);
        if (len>4 &&
            sTitle [len-4] == '.' &&
            sTitle [len-3] == 's' &&
            sTitle [len-2] == 't' &&
            sTitle [len-1] == 'k' )
        {
            sTitle [len-4] = '\0' ;
        }
    }


    if ( S3DClient_Init ( sWorkDirectory ) )
    {
        if (iRunMode == S3DClient_k_Mode_Normal )
        {
            if (CreateWin32Window ( hInstance, (bS3DClientOptions_FullScreen?iS3DClientOptions_FullWidth:iS3DClientOptions_Width),
                (bS3DClientOptions_FullScreen?iS3DClientOptions_FullHeight:iS3DClientOptions_Height), sTitle, true))
            {
                S3DClient_SetFullscreen         ( bS3DClientOptions_FullScreen ) ;
                S3DClient_SetClientType         ( S3DClient_Type_StandAlone ) ;

                S3DClient_LoadPack              ( sLoadingPack, sApplicationPack, sConfigXml ) ;

                while ( ! bWantStop  )
                {
                    FlushWin32Messages ( ) ;
                    if ( bFullscreenHasChanged && (--iSwitchCount <= 0) )
                    {
                        SwitchFullscreen ( );
                        iSwitchCount = 3 ;
                    }
                    if ( iSleepTime )
                    {
                        Sleep ( iSleepTime  );
                    }
                    S3DClient_RunOneFrame ( ) ;


                    bWantStop |= S3DClient_Stopped ( ) ;

                }
            }
        }
        else if (iRunMode == S3DClient_k_Mode_Options)
        {
            if (CreateWin32Window ( hInstance, 500, 370, "ShiVa 3D Player Options", false ))
            {
                S3DClient_SetFullscreen         ( false ) ;

                S3DClient_SetClientType         ( S3DClient_Type_Option ) ;
                S3DClient_DisplayOption         ( sApplicationPack ) ;


                while ( ! bWantStop  )
                {
                    FlushWin32Messages ( ) ;
                    if ( bFullscreenHasChanged && (--iSwitchCount <= 0) )
                    {
                        SwitchFullscreen ( );
                        iSwitchCount = 3 ;
                    }
                    if ( iSleepTime )
                    {
                        Sleep ( iSleepTime  );
                    }
                    S3DClient_RunOneFrame ( ) ;


                    bWantStop |= S3DClient_Stopped ( ) ;
                }
            }
        }
        else if (iRunMode == S3DClient_k_Mode_About)
        {
            if (CreateWin32Window ( hInstance, 500, 370, "About ShiVa 3D Player", false ))
            {
                S3DClient_SetFullscreen         ( false ) ;

                S3DClient_SetClientType         ( S3DClient_Type_About ) ;
                S3DClient_DisplayAbout          ( sApplicationPack ) ;


                while ( ! bWantStop  )
                {
                    FlushWin32Messages ( ) ;
                    if ( bFullscreenHasChanged && (--iSwitchCount <= 0) )
                    {
                        SwitchFullscreen ( );
                        iSwitchCount = 3 ;
                    }
                    if ( iSleepTime )
                    {
                        Sleep ( iSleepTime  );
                    }

                    S3DClient_RunOneFrame ( ) ;

                    bWantStop |= S3DClient_Stopped ( ) ;

                }
            }
        }


        S3DClient_Shutdown ( ) ;
    }
    else
    {
        OutputDebugString ( "Could not initialize engine\n" ) ;
    }


    if ( sTitle )
    {
        free (sTitle);
    }

    return 0 ;

}
