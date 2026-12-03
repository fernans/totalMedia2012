--------------------------------------------------------------------------------
--  Function......... : moverVertice
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function asCalib.moverVertice ( mx, my, mz)
--------------------------------------------------------------------------------
	
	local t=nil
        local m = shape.getMesh ( scene.getTaggedObject ( application.getCurrentUserScene ( ), "output" ) )
        
        mesh.setSubsetVertexBufferDynamic ( m, 0, true )
        mesh.lockSubsetVertexBuffer ( m, 0, mesh.kLockReadWrite )
        
        local a
        if (this.seleccion ( )=="I") then a=0 end --0
        if (this.seleccion ( )=="O") then a=2 end --2
        if (this.seleccion ( )=="K") then a=3 end --3
        if (this.seleccion ( )=="L") then a=1 end --1
        
        local x,y,z = mesh.getSubsetVertexPosition ( m, 0, a )
        x=x+mx; y=y+my; z=z+mz;
        mesh.setSubsetVertexPosition ( m, 0, a, x,y,z )
            local x,y,z = mesh.getSubsetVertexPosition ( m, 0, 4 ) --central
            x=x+(mx/4); y=y+(my/4); z=z+(mz/4);
            mesh.setSubsetVertexPosition ( m, 0, 4, x,y,z ) --central
            
        mesh.unlockSubsetVertexBuffer ( m,0 )
        mesh.updateBoundingVolumes ( m )
        
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
