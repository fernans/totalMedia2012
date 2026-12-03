--------------------------------------------------------------------------------
--  Function......... : ocultarFichas
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.ocultarFichas ( )
--------------------------------------------------------------------------------
	
    for i=1, 8 do
        local d=table.getAt ( this.objetos ( ), i-1 )
        if (d ~= nil) then
            --object.setVisible ( d, false )
            object.setScale ( d, 0,0,0 )
            --shape.overrideMeshMaterialEffectMap0 ( d, nil, shape.kMapTypeTexture )
        end
        -- ocultar los huecos tambien
        d=table.getAt ( this.huecos ( ), i-1 )
        if (d~=nil) then
            object.setVisible ( d, false )
        end
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
