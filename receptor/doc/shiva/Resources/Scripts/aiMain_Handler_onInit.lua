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
    scene.setBackgroundColor ( application.getCurrentUserScene ( ), 0,0,0 ) -- poner fondo a negro
    application.setCurrentUserActiveCamera ( scene.getTaggedObject ( application.getCurrentUserScene ( ), "camara" ) )
    -- crear y guardar referencias a objetos
    for i=1, 8 do
        local d=scene.createRuntimeObject ( application.getCurrentUserScene ( ), "caja" )
        table.add ( this.objetos ( ), d )
        object.setVisible ( d, false )
        object.setScale ( d, this.escalaFicha ( ),this.escalaFicha ( ),this.escalaFicha ( ) )
        --shape.overrideMeshMaterialEffectMap0 ( d, "num"..i, shape.kMapTypeTexture )
    end

    -- crear y guardar referencias a los huecos
    for i=1, 8 do
        local d=scene.createRuntimeObject ( application.getCurrentUserScene ( ), "caja" )
        table.add ( this.huecos ( ), d )
        object.setVisible ( d, false )
        object.setTranslation ( d, 0,0,-11, object.kGlobalSpace ) --huecos mas atras, para que no tapen
        object.setRotation ( d, 0,180,0, object.kGlobalSpace )
        object.setScale ( d, this.escalaHueco(),this.escalaHueco(),this.escalaHueco() )
        --shape.overrideMeshMaterialEffectMap0 ( d, "num"..i, shape.kMapTypeTexture )
    end
    
    -- crear "flags" de huecos activados
    for i=1, 8 do
        table.add ( this.huecosActivos ( ), false )
        table.add ( this.fichasActivas ( ), false )
    end
    
    -- precarga de texturas
    table.empty(this.temp())
    -- juego1
        table.add ( this.temp ( ), "FICHA_1A_OFF" )
        table.add ( this.temp ( ), "FICHA_1A_ON" )
        table.add ( this.temp ( ), "HEX_1A" )
        table.add ( this.temp ( ), "FICHA_1B_OFF" )
        table.add ( this.temp ( ), "FICHA_1B_ON" )
        table.add ( this.temp ( ), "HEX_1B" )
        table.add ( this.temp ( ), "FICHA_1C_OFF" )
        table.add ( this.temp ( ), "FICHA_1C_ON" )
        table.add ( this.temp ( ), "HEX_1C" )
    --juego2
    for i=1,8 do
        table.add ( this.temp ( ), "FICHA_2"..i.."_OFF" )
        table.add ( this.temp ( ), "FICHA_2"..i.."_ON" )
        -- juego3
        table.add ( this.temp ( ), "FICHA_3"..i.."_OFF" )
        table.add ( this.temp ( ), "FICHA_3"..i.."_ON" )
        table.add ( this.temp ( ), "HEX_3" )
    end
    table.add ( this.temp ( ), "HEX_2Ac" )
    table.add ( this.temp ( ), "HEX_2Bc" )
    table.add ( this.temp ( ), "HEX_2Av" )
    table.add ( this.temp ( ), "HEX_2Bv" )
    table.add ( this.temp ( ), "HEX_2C" )
    -- forzar carga de texturas
    for i=1,table.getSize (this.temp()) do
    log.message ( "forzando "..i.."/"..table.getSize (this.temp()).." : "..table.getAt(this.temp(),i-1) )
        application.forceResourceToStayLoaded(table.getAt(this.temp(),i-1),application.kResourceTypeTextureClip,true)
    end
    table.empty ( this.temp ( ) )
    
    -- crear HUDs (textura base)
    --hud.newTemplateInstance ( application.getCurrentUser ( ), "layout", "__" )
    --log.message ( application.getPackDirectory ( ) )
    --hud.setMovieExternalClip ( p, "file://"..application.getPackDirectory ( ).."/test_FULL_HD_x_6.theora.ogg" )

--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
