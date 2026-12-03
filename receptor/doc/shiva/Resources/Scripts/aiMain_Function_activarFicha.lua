--------------------------------------------------------------------------------
--  Function......... : activarFicha
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.activarFicha ( ficha, estado )
--------------------------------------------------------------------------------
	
	local fact = table.getAt ( this.fichasActivas ( ), ficha )
    local f=table.getAt ( this.objetos ( ), ficha )
    if (estado and not fact) then
        -- activar, y no estaba activa
        shape.overrideMeshMaterialEffectMap0 ( f, table.getAt(this.texturasFichasActivas(),ficha) , shape.kMapTypeTextureClip )
        table.setAt ( this.fichasActivas ( ), ficha, true )
    end
    if (not estado and fact) then
        -- desactiva, y estaba activo
        shape.overrideMeshMaterialEffectMap0 ( f, table.getAt(this.texturasFichas(),ficha) , shape.kMapTypeTextureClip )
        table.setAt ( this.fichasActivas ( ), ficha, false )
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
