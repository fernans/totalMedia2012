--------------------------------------------------------------------------------
--  Handler.......... : onSetConfig
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function asCalib.onSetConfig ( id, mx,my )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--
    if (id=="I" or id=="O" or id=="K" or id=="L" or id=="P") then -- vista
        local m = shape.getMesh ( scene.getTaggedObject ( application.getCurrentUserScene ( ), "output" ) )
        mesh.setSubsetVertexBufferDynamic ( m, 0, true )
        mesh.lockSubsetVertexBuffer ( m, 0, mesh.kLockReadWrite )
        local a
        if (id=="I") then a=0 end
        if (id=="O") then a=2 end
        if (id=="K") then a=3 end
        if (id=="L") then a=1 end
        if (id=="P") then a=4 end
        local x,y,z = mesh.getSubsetVertexPosition ( m, 0, a )
        x=mx; y=my;
        mesh.setSubsetVertexPosition ( m, 0, a, x,y,z )
        mesh.unlockSubsetVertexBuffer ( m,0 )
        mesh.updateBoundingVolumes ( m )
    end
    
    if (id=="S") then --scala ejes
        this.factorX ( mx )
        this.factorY ( my )
        user.sendEvent(this.getUser ( ), "aiMain", "onSetFactors", mx, my)
    end
    
    if (id=="D") then --Desplazamiento (offset) ejes
        this.despX ( mx )
        this.despY ( my )
        user.sendEvent(this.getUser ( ), "aiMain", "onSetOffsets", mx, my)
    end
    
    if (id=="F") then --scala ejes
        this.escalaFicha ( mx )
        this.escalaHueco ( my )
        user.sendEvent(this.getUser ( ), "aiMain", "onSetEscalas", mx, my)
    end
    
    if (id=="U") then --scala ejes
        this.umbralOffset ( mx )
        this.umbralWidth ( my )
       -- user.sendEvent(this.getUser ( ), "aiMain", "onSetEscalas", mx, my)
    end
    
    if (id=="R") then -- distorsion radial
        this.rx ( mx )
        this.ry ( my )
        user.sendEvent(this.getUser ( ), "aiMain", "onSetRadial", mx, my)
    end
    
    if (id=="1" or id=="2" or id=="3" or id=="4" or id=="5" or id=="6" or id=="7" or id=="8" or id=="9") then
        local name="hudCalib.corner"..id
        local c=hud.getComponent ( this.getUser ( ), name )
        if (c~=nil) then
            hud.setComponentPosition ( c, mx,my )
        end
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
