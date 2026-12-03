--------------------------------------------------------------------------------
--  Function......... : mostrarFichas
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.mostrarFichas ( )
--------------------------------------------------------------------------------
	
    for i=1, 8 do
        local d=table.getAt ( this.objetos ( ), i-1 )
        if (d ~= nil) then
            --object.setVisible ( d, false )
            object.setScale ( d, this.escalaFicha ( ),this.escalaFicha ( ),this.escalaFicha ( ))
            --shape.overrideMeshMaterialEffectMap0 ( d, nil, shape.kMapTypeTexture )
        end
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
