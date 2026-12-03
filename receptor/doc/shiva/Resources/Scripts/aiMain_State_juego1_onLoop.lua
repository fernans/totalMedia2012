--------------------------------------------------------------------------------
--  State............ : juego1
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.juego1_onLoop ( )
--------------------------------------------------------------------------------
	
    local distMin=1.1
    
    -- comprobar por hueco, si alguna ficha "lo satisface"
    local f,h,d=0
    local aciertos=0
    local activo=false
    
    
    if (this.jugando ( )) then
        if (this.tiempo ( )>0) then --queda tiempo
            table.empty ( this.temp ( ) )
            for i=0,2 do -- primer bloque (3a)
                activo=false
                h = table.getAt ( this.huecos ( ), i )
                for j=0,2 do
                    f = table.getAt ( this.objetos ( ), j )
                    if (object.isVisible ( f )) then
                        if (object.getDistanceToObject ( f,h )<distMin) then
                            activo=true
                            table.add ( this.temp ( ), j )
                        end
                    end
                end
                -- si alguno "lo satisface"...
                if (activo) then
                    aciertos=aciertos+1
                    if (not table.getAt ( this.huecosActivos ( ),i) ) then
                        -- no estaba activo, activar ahora
                        table.setAt ( this.huecosActivos ( ),i, true )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i,true) )
                    end
                else
                    if (table.getAt ( this.huecosActivos ( ),i) ) then
                        -- ya estaba activo, desactivar ahora
                        table.setAt ( this.huecosActivos ( ),i, false )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i) )
                    end
                end
            end
            
            for i=3,5 do -- segundo bloque (3b)
                activo=false
                h = table.getAt ( this.huecos ( ), i )
                for j=3,5 do
                    f = table.getAt ( this.objetos ( ), j )
                    if (object.isVisible ( f )) then
                        if (object.getDistanceToObject ( f,h )<distMin) then
                            activo=true
                            table.add ( this.temp ( ), j )
                        end
                    end
                end
                -- si alguno "lo satisface"...
                if (activo) then
                    aciertos=aciertos+1
                    if (not table.getAt ( this.huecosActivos ( ),i) ) then
                        -- no estaba activo, activar ahora
                        table.setAt ( this.huecosActivos ( ),i, true )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i,true) )
                    end
                else
                    if (table.getAt ( this.huecosActivos ( ),i) ) then
                        -- ya estaba activo, desactivar ahora
                        table.setAt ( this.huecosActivos ( ),i, false )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i) )
                    end
                end
            end
            
            for i=6,7 do -- trecer bloque (2c)
                activo=false
                h = table.getAt ( this.huecos ( ), i )
                for j=6,7 do
                    f = table.getAt ( this.objetos ( ), j )
                    if (object.isVisible ( f )) then
                        if (object.getDistanceToObject ( f,h )<distMin) then
                            activo=true
                            table.add ( this.temp ( ), j )
                        end
                    end
                end
                -- si alguno "lo satisface"...
                if (activo) then
                    aciertos=aciertos+1
                    if (not table.getAt ( this.huecosActivos ( ),i) ) then
                        -- no estaba activo, activar ahora
                        table.setAt ( this.huecosActivos ( ),i, true )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i,true) )
                    end
                else
                    if (table.getAt ( this.huecosActivos ( ),i) ) then
                        -- ya estaba activo, desactivar ahora
                        table.setAt ( this.huecosActivos ( ),i, false )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i) )
                    end
                end
            end
            
            -- activar/desactivar texturas de fichas
            for i=0,7 do
                this.activarFicha ( i, table.contains(this.temp(),i) )
                --[[
                local f=table.getAt ( this.objetos ( ), i )
                if (table.contains ( this.temp ( ), f )) then --activar
                        if (not table.getAt(this.fichasActivas(),i)) then --activar textura
                            shape.overrideMeshMaterialEffectMap0 ( f, table.getAt(this.texturasFichasActivas(),i) , shape.kMapTypeTexture )
                        end
                        table.setAt ( this.fichasActivas ( ), i, true )
                else --desactivar
                        if (table.getAt(this.fichasActivas(),i)) then --desactivar textura
                            shape.overrideMeshMaterialEffectMap0 ( f, table.getAt(this.texturasFichas(),i) , shape.kMapTypeTexture )
                        end
                        table.setAt ( this.fichasActivas ( ), i, false )
                end
                --]]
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
    end -- this.jugando ( )
    
    --[[
    local f
    local h
    local v
    local d = 0
    local str = ""
    local aciertos = 0
    if (this.jugando ( )) then
        -- comprobar si han juntado mucho la ficha 1 y su hueco
        for i=0,7 do
            f = table.getAt ( this.objetos ( ), i )
            h = table.getAt ( this.huecos ( ), i )
            v = object.isVisible ( f )
            d = object.getDistanceToObject ( f, h )
            if (v) then str=str..(i+1)..": "..d.."\n" end
            local act = table.getAt ( this.huecosActivos ( ), i )
            if ((not act) and (v and d < 1.2)) then
                -- activar
                table.setAt ( this.huecosActivos ( ), i, true )
                this.sendEvent ( "onEnviarTecla", "+"..this.numToTecla(i) )
                act=true
            elseif (act and (d > 1.2 or (not v))) then
                -- desactivar
                table.setAt ( this.huecosActivos ( ), i, false )
                this.sendEvent ( "onEnviarTecla", this.numToTecla(i) )
                act=false
            end
            if (act) then aciertos=aciertos+1 end
        end
        if (aciertos==2) then   -- seran 8 (temporalmente con 2 gano)
            -- juego completado
            this.jugando ( false )
            user.postEvent ( this.getUser ( ), 3, "aiMain", "onContinuar" )
        end
    end --jugando
    
    local info2 = hud.getComponent ( this.getUser ( ), "__.info2" )
    hud.setLabelText ( info2, str )
    --]]
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
