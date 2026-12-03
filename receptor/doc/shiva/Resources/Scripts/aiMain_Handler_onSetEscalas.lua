--------------------------------------------------------------------------------
--  Handler.......... : onSetEscalas
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onSetEscalas ( sx, sy )
--------------------------------------------------------------------------------
	
	this.escalaFicha ( sx )
    this.escalaHueco ( sy )
	log.message ( "onSetEscalas: "..sx..","..sy )
	
    for i=1, 8 do
        local d=table.getAt ( this.objetos ( ), i-1 )
        if (d ~= nil) then
            object.setScale ( d, this.escalaFicha ( ),this.escalaFicha ( ),this.escalaFicha ( ) )
        end
        d=table.getAt ( this.huecos ( ), i-1 )
        if (d~=nil) then
            object.setScale ( d, this.escalaHueco ( ),this.escalaHueco ( ),this.escalaHueco ( ) )
        end
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
