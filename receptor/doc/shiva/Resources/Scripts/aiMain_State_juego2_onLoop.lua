--------------------------------------------------------------------------------
--  State............ : juego2
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.juego2_onLoop ( )
--------------------------------------------------------------------------------
	
    	
    local distMin=1.1
    
    -- comprobar por hueco, si alguna ficha "lo satisface"
    local f,h,d=0
    local aciertos=0
    local activo=false
    if (this.jugando ( )) then
        if (this.tiempo ( )>0) then --queda tiempo
            table.empty ( this.temp ( ) )
            for i=0,1 do -- primer bloque (3a)
                activo=false
                h = table.getAt ( this.huecos ( ), i )
                for j=0,1 do
                    f = table.getAt ( this.objetos ( ), j )
                    if (object.isVisible ( f )) then
                        if (object.getDistanceToObject ( f,h )<distMin) then
                            activo=true
                            table.add ( this.temp ( ), j )
                        end
                    end
                end
                --[[ -- se activa por ficha, no por hueco
                -- si alguno "lo satisface"...
                if (activo) then
                    aciertos=aciertos+1
                    if (not table.getAt ( this.huecosActivos ( ),i) ) then
                        -- no estaba activo, activar ahora
                        table.setAt ( this.huecosActivos ( ),i, true )
                        this.sendEvent ( "onEnviarTecla", "+"..this.numToTecla(i) )
                    end
                else
                    if (table.getAt ( this.huecosActivos ( ),i) ) then
                        -- ya estaba activo, desactivar ahora
                        table.setAt ( this.huecosActivos ( ),i, false )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i) )
                    end
                end
                --]]
            end
            
            for i=2,4 do -- segundo bloque (3b)
                activo=false
                h = table.getAt ( this.huecos ( ), i )
                for j=2,4 do
                    f = table.getAt ( this.objetos ( ), j )
                    if (object.isVisible ( f )) then
                        if (object.getDistanceToObject ( f,h )<distMin) then
                            activo=true
                            table.add ( this.temp ( ), j )
                        end
                    end
                end
                --[[ -- se activa por ficha, no por hueco
                -- si alguno "lo satisface"...
                if (activo) then
                    aciertos=aciertos+1
                    if (not table.getAt ( this.huecosActivos ( ),i) ) then
                        -- no estaba activo, activar ahora
                        table.setAt ( this.huecosActivos ( ),i, true )
                        this.sendEvent ( "onEnviarTecla", "+"..this.numToTecla(i) )
                    end
                else
                    if (table.getAt ( this.huecosActivos ( ),i) ) then
                        -- ya estaba activo, desactivar ahora
                        table.setAt ( this.huecosActivos ( ),i, false )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i) )
                    end
                end
                --]]
            end
            
            for i=5,7 do -- trecer bloque (2c)
                activo=false
                h = table.getAt ( this.huecos ( ), i )
                for j=5,7 do
                    f = table.getAt ( this.objetos ( ), j )
                    if (object.isVisible ( f )) then
                        if (object.getDistanceToObject ( f,h )<distMin) then
                            activo=true
                            table.add ( this.temp ( ), j )
                        end
                    end
                end
                --[[ -- se activa por ficha, no por hueco
                -- si alguno "lo satisface"...
                if (activo) then
                    aciertos=aciertos+1
                    if (not table.getAt ( this.huecosActivos ( ),i) ) then
                        -- no estaba activo, activar ahora
                        table.setAt ( this.huecosActivos ( ),i, true )
                        this.sendEvent ( "onEnviarTecla", "+"..this.numToTecla(i) )
                    end
                else
                    if (table.getAt ( this.huecosActivos ( ),i) ) then
                        -- ya estaba activo, desactivar ahora
                        table.setAt ( this.huecosActivos ( ),i, false )
                        this.sendEvent ( "onEnviarTecla", this.numToTecla(i) )
                    end
                end
                --]]
            end
            
            -- activar/desactivar texturas de fichas
            for i=0,7 do
                --this.activarFicha ( i, table.contains(this.temp(),i) )
                
                local f=table.getAt ( this.objetos ( ), i )
                local act=table.getAt ( this.fichasActivas ( ), i )
                if (table.contains ( this.temp ( ), i ) and not act) then
                    -- activada (y no ya de antes)
                    -- enviar tecla (encender)
                    this.sendEvent ( "onEnviarTecla", this.numToTecla (i,true) )
                    this.activarFicha ( i, true )
                end
                if (not table.contains ( this.temp ( ),i ) and act) then
                    -- desactivada (y estaba antes)
                    -- enviar tecla (apagar)
                    this.sendEvent ( "onEnviarTecla", this.numToTecla (i) )
                    this.activarFicha ( i, false)
                end
                if (table.contains(this.temp(),i)) then
                    aciertos=aciertos+1
                end
                --[[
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
