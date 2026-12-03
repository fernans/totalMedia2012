--------------------------------------------------------------------------------
--  State............ : juego2
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.juego2_onEnter ( )
--------------------------------------------------------------------------------
	
    this.sendEvent ( "onEnviarTecla", "a" ) --avanzar (desde video2 a juego2)
	this.currentState ( "juego2" )
     -- preparar texturas de las fichas
    table.empty ( this.texturasFichas ( ) )
    table.empty ( this.texturasFichasActivas ( ) )
    table.empty ( this.texturasHuecos ( ) )
    -- cada ficha es distinta
    for i=1,8 do
        table.add ( this.texturasFichas ( ), "FICHA_2"..i.."_OFF" )
        table.add ( this.texturasFichasActivas ( ), "FICHA_2"..i.."_ON" )
    end
    -- texturas para los huecos
    local post = "c"
    if (this.idiomaCastellano ( )) then post="c" else post="v" end
    table.add ( this.texturasHuecos ( ), "HEX_2A"..post )
    table.add ( this.texturasHuecos ( ), "HEX_2A"..post )
    table.add ( this.texturasHuecos ( ), "HEX_2B"..post )
    table.add ( this.texturasHuecos ( ), "HEX_2B"..post )
    table.add ( this.texturasHuecos ( ), "HEX_2B"..post )
    table.add ( this.texturasHuecos ( ), "HEX_2C" )
    table.add ( this.texturasHuecos ( ), "HEX_2C" )
    table.add ( this.texturasHuecos ( ), "HEX_2C" )
    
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
    object.translate(table.getAt(this.huecos(),0), (16.7*12/100)-6 , (-46.7*8/100)+4 ,-11,object.kGlobalSpace) object.rotate(table.getAt(this.huecos(),0),0,0,-90,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),1), (24.9*12/100)-6 , (-52.8*8/100)+4 ,-11,object.kGlobalSpace) object.rotate(table.getAt(this.huecos(),1),0,0,-90,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),2), (35.4*12/100)-6 , (-42.7*8/100)+4 ,-11,object.kGlobalSpace) object.rotate(table.getAt(this.huecos(),2),0,0,-90,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),3), (42.2*12/100)-6 , (-48.5*8/100)+4 ,-11,object.kGlobalSpace) object.rotate(table.getAt(this.huecos(),3),0,0,-90,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),4), (47.2*12/100)-6 , (-34.7*8/100)+4 ,-11,object.kGlobalSpace) object.rotate(table.getAt(this.huecos(),4),0,0,-90,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),5), (63.6*12/100)-6 , (-38.2*8/100)+4 ,-11,object.kGlobalSpace) object.rotate(table.getAt(this.huecos(),5),0,0,-90,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),6), (70.1*12/100)-6 , (-33.0*8/100)+4 ,-11,object.kGlobalSpace) object.rotate(table.getAt(this.huecos(),6),0,0,-90,object.kGlobalSpace)
    object.translate(table.getAt(this.huecos(),7), (81.5*12/100)-6 , (-38.8*8/100)+4 ,-11,object.kGlobalSpace) object.rotate(table.getAt(this.huecos(),7),0,0,-90,object.kGlobalSpace)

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
