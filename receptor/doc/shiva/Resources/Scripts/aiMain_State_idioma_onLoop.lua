--------------------------------------------------------------------------------
--  State............ : idioma
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.idioma_onLoop ( )
--------------------------------------------------------------------------------
	
    -- distancia minima necesaria
    local minDist = 2
    
    table.empty ( this.temp ( ) ) -- en principio, no estan activas
    
    -- Castellano
    -- para todo aquel par visible, guardar si su posicion es menor
    -- combinaciones 1-2 1-3 1-4, 2-3, 2-4, 3-4
    local numCastellano = 0
    local distCastellano = 100000
    local distCastellano2 = 100000
    local distCastellano3 = 100000
    local f1 = table.getAt ( this.objetos ( ), 0 )
    local f2 = table.getAt ( this.objetos ( ), 1 )
    local f3 = table.getAt ( this.objetos ( ), 2 )
    local f4 = table.getAt ( this.objetos ( ), 3 )
    if (object.isVisible(f1) and object.isVisible (f2) ) then
        numCastellano=numCastellano+1
        local d = object.getDistanceToObject ( f1,f2 )
        if (d<distCastellano) then 
            distCastellano3=distCastellano2
            distCastellano2=distCastellano
            distCastellano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 0 ) --marcar activa
            table.add ( this.temp ( ), 1 ) --marcar activa
        end
    end
    if (object.isVisible(f1) and object.isVisible (f3) ) then
        numCastellano=numCastellano+1
        local d = object.getDistanceToObject ( f1,f3 )
        if (d<distCastellano) then 
            distCastellano3=distCastellano2
            distCastellano2=distCastellano
            distCastellano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 0 ) --marcar activa
            table.add ( this.temp ( ), 2 ) --marcar activa
        end
    end
    if (object.isVisible(f1) and object.isVisible (f4) ) then
        numCastellano=numCastellano+1
        local d = object.getDistanceToObject ( f1,f4 )
        if (d<distCastellano) then
            distCastellano3=distCastellano2
            distCastellano2=distCastellano
            distCastellano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 0 ) --marcar activa
            table.add ( this.temp ( ), 3 ) --marcar activa
        end
    end
    if (object.isVisible(f2) and object.isVisible (f3) ) then
        numCastellano=numCastellano+1
        local d = object.getDistanceToObject ( f2,f3 )
        if (d<distCastellano) then 
            distCastellano3=distCastellano2
            distCastellano2=distCastellano
            distCastellano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 1 ) --marcar activa
            table.add ( this.temp ( ), 2 ) --marcar activa
        end
    end
    if (object.isVisible(f2) and object.isVisible (f4) ) then
        numCastellano=numCastellano+1
        local d = object.getDistanceToObject ( f2,f4 )
        if (d<distCastellano) then
            distCastellano3=distCastellano2
            distCastellano2=distCastellano
            distCastellano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 1 ) --marcar activa
            table.add ( this.temp ( ), 3 ) --marcar activa
        end
    end
    if (object.isVisible(f3) and object.isVisible (f4) ) then
        numCastellano=numCastellano+1
        local d = object.getDistanceToObject ( f3,f4 )
        if (d<distCastellano) then
            distCastellano3=distCastellano2
            distCastellano2=distCastellano
            distCastellano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 2 ) --marcar activa
            table.add ( this.temp ( ), 3 ) --marcar activa
        end
    end
    -- deben ser 3 visibles, los mas alejados menor del limite
    if (distCastellano3<minDist) then
    --if (numCastellano==3 and distCastellano<minDist) or
    --   (numCastellano==4 and distCastellano2<minDist) then
            -- enviar comando a la pantalla principal
            this.idiomaCastellano ( true )
            this.sendEvent ( "onEnviarTecla", "2" ) --castellano
            this.videoIntro ( )
    end
    
    -- Castellano
    -- para todo aquel par visible, guardar si su posicion es mayor
    -- combinaciones 5-6 5-7 5-8, 6-7, 6-8, 7-8
    local numValenciano = 0
    local distValenciano = 100000
    local distValenciano2 = 100000
    local distValenciano3 = 100000
    local f5 = table.getAt ( this.objetos ( ), 4 )
    local f6 = table.getAt ( this.objetos ( ), 5 )
    local f7 = table.getAt ( this.objetos ( ), 6 )
    local f8 = table.getAt ( this.objetos ( ), 7 )
    if (object.isVisible(f5) and object.isVisible (f6) ) then
        numValenciano=numValenciano+1
        local d = object.getDistanceToObject ( f5,f6 )
        if (d<distValenciano) then
            distValenciano3=distValenciano2
            distValenciano2=distValenciano
            distValenciano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 4 ) --marcar activa
            table.add ( this.temp ( ), 5 ) --marcar activa
        end
    end
    if (object.isVisible(f5) and object.isVisible (f7) ) then
        numValenciano=numValenciano+1
        local d = object.getDistanceToObject ( f5,f7 )
        if (d<distValenciano) then
            distValenciano3=distValenciano2
            distValenciano2=distValenciano
            distValenciano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 4 ) --marcar activa
            table.add ( this.temp ( ), 6 ) --marcar activa
        end
    end
    if (object.isVisible(f5) and object.isVisible (f8) ) then
        numValenciano=numValenciano+1
        local d = object.getDistanceToObject ( f5,f8 )
        if (d<distValenciano) then
            distValenciano3=distValenciano2
            distValenciano2=distValenciano
            distValenciano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 4 ) --marcar activa
            table.add ( this.temp ( ), 7 ) --marcar activa
        end
    end
    if (object.isVisible(f6) and object.isVisible (f7) ) then
        numValenciano=numValenciano+1
        local d = object.getDistanceToObject ( f6,f7 )
        if (d<distValenciano) then
            distValenciano3=distValenciano2
            distValenciano2=distValenciano
            distValenciano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 5 ) --marcar activa
            table.add ( this.temp ( ), 6 ) --marcar activa
        end
    end
    if (object.isVisible(f6) and object.isVisible (f8) ) then
        numValenciano=numValenciano+1
        local d = object.getDistanceToObject ( f6,f8 )
        if (d<distValenciano) then 
            distValenciano3=distValenciano2
            distValenciano2=distValenciano
            distValenciano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 5 ) --marcar activa
            table.add ( this.temp ( ), 7 ) --marcar activa
        end
    end
    if (object.isVisible(f7) and object.isVisible (f8) ) then
        numValenciano=numValenciano+1
        local d = object.getDistanceToObject ( f7,f8 )
        if (d<distValenciano) then 
            distValenciano3=distValenciano2
            distValenciano2=distValenciano
            distValenciano=d
        end
        if (d<minDist) then
            table.add ( this.temp ( ), 6 ) --marcar activa
            table.add ( this.temp ( ), 7 ) --marcar activa
        end
    end
    -- deben ser 3 visibles, los mas alejados menor del limite
    if (distValenciano3<minDist) then
    --if (numValenciano==3 and distValenciano<minDist) or
    --   (numValenciano==4 and distValenciano2<minDist) then
            -- enviar comando a la pantalla principal
            this.idiomaCastellano ( false )
            this.sendEvent ( "onEnviarTecla", "3" ) --valenciano
            this.videoIntro ( )
    end
    
    
    -- activar o desactivar las etiquetas
    for i=0, 7 do
        this.activarFicha (i, table.contains ( this.temp ( ), i ))
    end
    
    --[[
    -- combinaciones 1-2 1-3 1-4, 2-3, 2-4, 3-4
    -- si visibles y cerca, sumar
    local numCastellano = 0
    local f1 = table.getAt ( this.objetos ( ), 0 )
    local f2 = table.getAt ( this.objetos ( ), 1 )
    local f3 = table.getAt ( this.objetos ( ), 2 )
    local f4 = table.getAt ( this.objetos ( ), 3 )
    if (object.isVisible(f1) ) then
        if (object.isVisible(f2) and (object.getDistanceToObject(f1,f2)<minDist) ) then numCastellano=numCastellano+1 end
        if (object.isVisible(f3) and (object.getDistanceToObject(f1,f3)<minDist) ) then numCastellano=numCastellano+1 end
        if (object.isVisible(f4) and (object.getDistanceToObject(f1,f4)<minDist) ) then numCastellano=numCastellano+1 end
    end
    if (object.isVisible(f2) ) then
        if (object.isVisible(f3) and (object.getDistanceToObject (f2,f3)<minDist) ) then numCastellano=numCastellano+1 end
        if (object.isVisible(f4) and (object.getDistanceToObject (f2,f4)<minDist) ) then numCastellano=numCastellano+1 end
    end
    if (object.isVisible(f3) ) then
        if (object.isVisible(f4) and (object.getDistanceToObject (f3,f4)<minDist) ) then numCastellano=numCastellano+1 end
    end
    -- necesario 3 cerca (2 enlaces)
    if (numCastellano>=3) then
            -- enviar comando a la pantalla principal
            this.idiomaCastellano ( true )
            this.sendEvent ( "onEnviarTecla", "2" ) --castellano
            this.videoIntro ( )
    end
    --]]
    
    --[[
    -- comprobar si han juntado mucho las fichas 5 y 6
    local f3 = table.getAt ( this.objetos ( ), 4 )
    local f4 = table.getAt ( this.objetos ( ), 5 )
    local nV = 0
    if (object.isVisible ( f3 ) and object.isVisible ( f4 )) then
        nV = object.getDistanceToObject ( f3,f4 )
        if (nV < 2) then
            -- enviar comando a la pantalla principal
            this.idiomaCastellano ( false )
            this.sendEvent ( "onEnviarTecla", "3" ) --vbalenciano
            this.videoIntro ( )
        end
    end
    --]]
    
    --local info2 = hud.getComponent ( this.getUser ( ), "__.info2" )
    --hud.setLabelText ( info2, "f1-f2: "..nC.."     f3-f4: "..nV )
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
