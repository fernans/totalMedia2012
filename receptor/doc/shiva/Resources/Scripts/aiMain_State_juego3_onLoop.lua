--------------------------------------------------------------------------------
--  State............ : juego3
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.juego3_onLoop ( )
--------------------------------------------------------------------------------
	
    local distMin=1.1
        
    local f
    local h
    local v
    local d = 0
    local str = ""
    local aciertos = 0
    if (this.jugando ( )) then
        if (this.tiempo ( )>0) then --queda tiempo
            -- comprobar si han juntado mucho la ficha 1 y su hueco
            for i=0,7 do
                f = table.getAt ( this.objetos ( ), i )
                h = table.getAt ( this.huecos ( ), i )
                v = object.isVisible ( f )
                d = object.getDistanceToObject ( f, h )
                if (v) then str=str..(i+1)..": "..d.."\n" end
                local act = table.getAt ( this.huecosActivos ( ), i )
                if ((not act) and (v and d < distMin)) then
                    -- activar
                    table.setAt ( this.huecosActivos ( ), i, true )
                    this.sendEvent ( "onEnviarTecla", this.numToTecla(i,true) )
                    act=true
                    -- activar etiqueta
                    this.activarFicha ( i, true )
                    --shape.overrideMeshMaterialEffectMap0 ( f, table.getAt(this.texturasFichasActivas(),i), shape.kMapTypeTexture )
                elseif (act and (d > distMin or (not v))) then
                    -- desactivar
                    table.setAt ( this.huecosActivos ( ), i, false )
                    this.sendEvent ( "onEnviarTecla", this.numToTecla(i) )
                    act=false
                    -- desactivar etiqueta
                    this.activarFicha ( i, false )
                    --shape.overrideMeshMaterialEffectMap0 ( f, table.getAt(this.texturasFichas(),i), shape.kMapTypeTexture )
                end
                if (act) then aciertos=aciertos+1 end
            end
            if (aciertos>=8) then   -- seran 8 (temporalmente con 2 gano)
                -- juego completado
                this.jugando ( false )
                this.sendEvent ( "onEnviarTecla", "G" )
                --user.postEvent ( this.getUser ( ), 3, "aiMain", "onContinuar" )
            end
        else -- tiempo
            -- juego completado PERDER
            this.jugando ( false )
            this.sendEvent ( "onEnviarTecla", "g" )
            --user.postEvent ( this.getUser ( ), 3, "aiMain", "onContinuar" )
        end
    end --jugando
    
    --local info2 = hud.getComponent ( this.getUser ( ), "__.info2" )
    --hud.setLabelText ( info2, str )
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
