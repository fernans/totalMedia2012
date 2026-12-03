--------------------------------------------------------------------------------
--  Handler.......... : onIniciar
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function asCalib.onIniciar (  )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--
    -- ocultar cursor
    hud.setCursorVisible ( application.getCurrentUser ( ), false )

    -- conectar "fondo" con PixelMap "pmFondo"
    local fondo = application.getCurrentUserSceneTaggedObject ( "fondo" )
    shape.overrideMeshMaterialEffectMap0 ( fondo, "pmFondo", shape.kMapTypePixelMap )
    object.setVisible ( fondo, false )
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
