--------------------------------------------------------------------------------
--  Handler.......... : onInit
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onInit (  )
--------------------------------------------------------------------------------
	-- cargar scena
	application.setCurrentUserScene ( "main" )
    hud.setCursorVisible ( application.getCurrentUser ( ), false )

    -- conectar "fondo" con PixelMap "pmFondo"
    local fondo = application.getCurrentUserSceneTaggedObject ( "fondo" )
    shape.overrideMeshMaterialEffectMap0 ( fondo, "pmFondo", shape.kMapTypePixelMap )
    
    
    local obj11=application.getCurrentUserSceneTaggedObject ( "etiqueta" )
    object.setVisible ( obj11, false ) 
    
    
    --** local obj22=application.getCurrentUserSceneTaggedObject ( "marca" )
    --** object.setVisible ( obj22, true ) 

    -- cargar archivo externo "config.txt" (xml con "prefijo" para imagenes a guardar)
    --** xml.receive ( this.hXml ( ), application.getPackDirectory ( ).."/config.txt" ) 
    
    -- cargar videos externos (numVideos)
    --** for a = 1, this.numVideos ( ) do
    --**   cache.addFile ( "textura"..a..".ogg", "./Videos/textura"..a..".ogg" )
    --** end
    
    -- crear HUDs
    --hud.newTemplateInstance ( application.getCurrentUser ( ), "datos", "_" )
    
    -- Quita los banners de los lados
    --** hud.newTemplateInstance ( application.getCurrentUser ( ), "adornos", "__" )
    
    -- Quita las etiquetas en rojo
    --** hud.newTemplateInstance ( application.getCurrentUser ( ), "save" , "save" )
    
    --** hud.setComponentRotation(hud.getComponent ( application.getCurrentUser ( ), "save.lbSaved"), -90 )
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
