--------------------------------------------------------------------------------
--  Handler.......... : onEnterFrame
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onEnterFrame (  )
--------------------------------------------------------------------------------
	
    -- ocultar todo si ha pasado "tlimit" frames sin actualizar informacion de AR
    local t=this.loosed ( )
	this.loosed ( t+1)
    
    
    
    --Etiqueta inicial que desaparece
    --** if (t>this.tlimit ( )) then
    --**   local obj=application.getCurrentUserSceneTaggedObject ( "etiqueta" )
    --**   object.setVisible ( obj, false )
    --** end
    
    -- salir si ha pasado "pressQuitLimit" frames pulsandose la tecla de salida
    if (this.pressQuitFlag ( )) then
        this.pressQuit ( this.pressQuit ( )+1)
        if (this.pressQuit ( )>this.pressQuitLimit ( )) then
            user.sendEvent ( application.getCurrentUser ( ), "aiMain", "onQuit" )    
        end
    else
        this.pressQuit ( 0 );
    end
    
    --comprobar si ya tengo la configuracion de "prefijo"
    --if ((this.prefijo ( )=="") and ( cache.getFileStatus ( "prefijo.xml" ) == 1)) then
    --** if ((this.prefijo ( )=="") and ( xml.getReceiveStatus ( this.hXml ( ) )== 1)) then
    --**     log.message ( "prefijo cargado! :)" )
    --**     local config=xml.getRootElement ( this.hXml ( ) )
    --**     this.prefijo ( xml.getAttributeValue ( xml.getElementAttributeWithName ( config, "prefijo" ) ) )
    --**     log.message ( this.prefijo ( ) )
    --** end
    
    -- comprobar si ya tengo cargados los videos externos
    -- log.message("textura1... loading: "..cache.getFileStatus ( "textura1.ogg" ))
    
    -- loop videos
    --** local panel = application.getCurrentUserSceneTaggedObject ( "panel" )
    --** local nMovieProgress = shape.getMeshSubsetMaterialEffectMap0MoviePlaybackProgress ( panel, 0 )
    --** if (nMovieProgress == 1) then
    --**     shape.stopMeshSubsetMaterialEffectMap0Movie ( panel, 0 )
    --**     shape.playMeshSubsetMaterialEffectMap0Movie ( panel, 0 )
    --** end
    
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
