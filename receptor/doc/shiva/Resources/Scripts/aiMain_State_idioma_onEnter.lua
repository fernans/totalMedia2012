--------------------------------------------------------------------------------
--  State............ : idioma
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.idioma_onEnter ( )
--------------------------------------------------------------------------------
    -- preparar texturas de las fichas
    table.empty ( this.texturasFichas ( ) )
    table.empty ( this.texturasFichasActivas ( ) )
    for i=1, 4 do
        table.add ( this.texturasFichas ( ), "ESP_OFF" )
        table.add ( this.texturasFichasActivas ( ), "ESP_ON" )
    end
    for i=5, 8 do
        table.add ( this.texturasFichas ( ), "VAL_OFF" )
        table.add ( this.texturasFichasActivas ( ), "VAL_ON" )
    end
    
    -- precargar texturas
    for i=1, 8 do
        local d=table.getAt ( this.objetos ( ), i-1 )
        if (d ~= nil) then
            --object.setVisible ( d, false )
            shape.overrideMeshMaterialEffectMap0 ( d, table.getAt(this.texturasFichas(),i-1) , shape.kMapTypeTextureClip )
        end
        table.setAt ( this.fichasActivas ( ), i-1, false )
    end
    
    -- enviar comando a la pantalla principal
    this.sendEvent ( "onEnviarTecla", "1" )
    
    this.mostrarFichas ( )
    
    this.currentState ( "idioma")
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
