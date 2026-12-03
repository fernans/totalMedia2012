--------------------------------------------------------------------------------
--  State............ : juego3
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.juego3_onEnter ( )
--------------------------------------------------------------------------------
	
    this.sendEvent ( "onEnviarTecla", "a" ) --avanzar (desde video3 a juego3)
	this.currentState ( "juego3" )
    -- preparar texturas de las fichas
    table.empty ( this.texturasFichas ( ) )
    table.empty ( this.texturasFichasActivas ( ) )
    table.empty ( this.texturasHuecos ( ) )
    -- cada ficha es distinta
    for i=1,8 do
        table.add ( this.texturasFichas ( ), "FICHA_3"..i.."_OFF" )
        table.add ( this.texturasFichasActivas ( ), "FICHA_3"..i.."_ON" )
    end
    -- texturas para los huecos
    for i=1, 8 do
            table.add ( this.texturasHuecos ( ), "HEX_3" )
    end
    
    -- precargar texturas
    for i=1, 8 do
        local d=table.getAt ( this.objetos ( ), i-1 )
        if (d ~= nil) then
            --object.setVisible ( d, false )
            shape.overrideMeshMaterialEffectMap0 ( d, table.getAt(this.texturasFichas(),i-1), shape.kMapTypeTextureClip )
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
    object.translate(table.getAt(this.huecos(),0), (15.1*12/100)-6 , (-58.2*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),1), (23.5*12/100)-6 , (-43.8*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),2), (32.3*12/100)-6 , (-50.0*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),3), (41.3*12/100)-6 , (-38.5*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),4), (51.6*12/100)-6 , (-43.2*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),5), (60.0*12/100)-6 , (-32.5*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),6), (72.8*12/100)-6 , (-39.0*8/100)+4 ,-11,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),7), (85.2*12/100)-6 , (-32.0*8/100)+4 ,-11,object.kGlobalSpace)

    -- preparar huecos activos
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
