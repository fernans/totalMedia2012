--------------------------------------------------------------------------------
--  Function......... : saveConfig
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function asCalib.saveConfig ( )
--------------------------------------------------------------------------------
	
	-- vista
    local m = shape.getMesh ( scene.getTaggedObject ( application.getCurrentUserScene ( ), "output" ) )
    mesh.setSubsetVertexBufferDynamic ( m, 0, true )
    mesh.lockSubsetVertexBuffer ( m, 0, mesh.kLockModeRead)
    local x,y,z = mesh.getSubsetVertexPosition ( m, 0, 0 ) -- I
    this.sendEvent ( "onSaveConfig", "I", x,y )
    local x,y,z = mesh.getSubsetVertexPosition ( m, 0, 2 ) -- O
    this.sendEvent ( "onSaveConfig", "O", x,y )
    local x,y,z = mesh.getSubsetVertexPosition ( m, 0, 3 ) -- K
    this.sendEvent ( "onSaveConfig", "K", x,y )
    local x,y,z = mesh.getSubsetVertexPosition ( m, 0, 1 ) -- L
    this.sendEvent ( "onSaveConfig", "L", x,y )
    local x,y,z = mesh.getSubsetVertexPosition ( m, 0, 4 ) -- P
    this.sendEvent ( "onSaveConfig", "P", x,y )
    
    -- scala ejes
    this.sendEvent ( "onSaveConfig", "S", this.factorX ( ), this.factorY ( ) )
    -- scala fichas y huecos
    this.sendEvent ( "onSaveConfig", "F", this.escalaFicha ( ), this.escalaHueco ( ) )
    -- desplazamiento ejes (centro ficha)
    this.sendEvent ( "onSaveConfig", "D", this.despX ( ), this.despY ( ) )
    -- distorsion radial
    this.sendEvent ( "onSaveConfig", "R", this.rx ( ), this.ry ( ) )
    -- umbrales de luz de camara
    this.sendEvent ( "onSaveConfig", "U", this.umbralOffset ( ), this.umbralWidth ( ) )
    
    -- camara
    local name="hudCalib.corner"
	local c=hud.getComponent ( this.getUser ( ), name.."1" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "1", x,y )
    end
    local c=hud.getComponent ( this.getUser ( ), name.."2" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "2", x,y )
    end
    local c=hud.getComponent ( this.getUser ( ), name.."3" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "3", x,y )
    end
    	local c=hud.getComponent ( this.getUser ( ), name.."4" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "4", x,y )
    end
    local c=hud.getComponent ( this.getUser ( ), name.."5" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "5", x,y )
    end
    local c=hud.getComponent ( this.getUser ( ), name.."6" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "6", x,y )
    end
    	local c=hud.getComponent ( this.getUser ( ), name.."7" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "7", x,y )
    end
    local c=hud.getComponent ( this.getUser ( ), name.."8" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "8", x,y )
    end
    local c=hud.getComponent ( this.getUser ( ), name.."9" )
    if (c~=nil) then 
        local x,y = hud.getComponentPosition ( c )
        this.sendEvent ( "onSaveConfig", "9", x,y )
    end
    
    this.sendEvent ( "onSaveConfigFinal" )
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
