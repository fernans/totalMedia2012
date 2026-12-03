--------------------------------------------------------------------------------
--  State............ : juego1
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.juego1_onEnter ( )
--------------------------------------------------------------------------------
	
    this.sendEvent ( "onEnviarTecla", "a" ) --avanzar (desde videoIntro a juego1)
	this.currentState ( "juego1" )
    -- preparar texturas de las fichas
    table.empty ( this.texturasFichas ( ) )
    table.empty ( this.texturasFichasActivas ( ) )
    for i=1, 3 do
        table.add ( this.texturasFichas ( ), "FICHA_1A_OFF" )
        table.add ( this.texturasFichasActivas ( ), "FICHA_1A_ON" )
        table.add ( this.texturasHuecos ( ), "HEX_1A" )
    end
    for i=4, 6 do
        table.add ( this.texturasFichas ( ), "FICHA_1B_OFF" )
        table.add ( this.texturasFichasActivas ( ), "FICHA_1B_ON" )
        table.add ( this.texturasHuecos ( ), "HEX_1B" )
    end
    for i=7, 8 do
        table.add ( this.texturasFichas ( ), "FICHA_1C_OFF" )
        table.add ( this.texturasFichasActivas ( ), "FICHA_1C_ON" )
        table.add ( this.texturasHuecos ( ), "HEX_1C" )
    end
    
    -- precargar texturas
    for i=1, 8 do
        local d=table.getAt ( this.objetos ( ), i-1 )
        if (d ~= nil) then
            --object.setVisible ( d, false )
            shape.overrideMeshMaterialEffectMap0 ( d, table.getAt(this.texturasFichas(),i-1) , shape.kMapTypeTextureClip )
        end
    end
    -- preparar texturas y lugares de los huecos
    for i=1, 8 do
        local d=table.getAt ( this.huecos ( ), i-1 )
        if (d ~= nil) then
            object.setVisible ( d, true )
            shape.overrideMeshMaterialEffectMap0 ( d, table.getAt(this.texturasHuecos(),i-1), shape.kMapTypeTextureClip )
            object.resetTranslation ( d, object.kGlobalSpace )
        end
    end
    -- posicion de los huecos
    object.translate(table.getAt(this.huecos(),0), (17.8*12/100)-6 , (-56.0*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),1), (24.1*12/100)-6 , (-43.0*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),2), (33.2*12/100)-6 , (-50.7*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),3), (40.4*12/100)-6 , (-38.3*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),4), (49.6*12/100)-6 , (-42.8*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),5), (55.0*12/100)-6 , (-34.5*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),6), (65.5*12/100)-6 , (-30.5*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),7), (79.6*12/100)-6 , (-33.7*8/100)+4 ,-11,object.kGlobalSpace)
    
    -- preparar fichas/huecos activos
    for i=1, 8 do
        table.setAt ( this.huecosActivos ( ), i-1, false )
        table.setAt ( this.fichasActivas ( ), i-1, false )
    end
    
    hud.destroyTemplateInstance ( this.getUser ( ), "tiempo" )
    hud.newTemplateInstance ( this.getUser ( ), "tiempo", "tiempo" )
    --this.tiempo ( 60*3 )
    --this.tiempoToText ( this.tiempo ( ), hud.getComponent ( this.getUser ( ), "tiempo.tiempo" ))
    --this.postEvent ( 1, "onTiempo" )
    
    this.lanzarTimer ()
    
    this.mostrarFichas ( )
    this.jugando ( true )
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
