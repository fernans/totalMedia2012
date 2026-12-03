--------------------------------------------------------------------------------
--  State............ : standBy
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.standBy_onLoop ( )
--------------------------------------------------------------------------------
	
    if (not this.reseting ( )) then
        local algo = 0
        for i=1, 8 do
            local d=table.getAt ( this.objetos ( ), i-1 )
            if (object.isVisible ( d )) then
                algo = algo + 1
            end
        end
        
        if (algo==1) then   -- para salir del standby, que haya 1 (pero solo 1) sobre la mesa
            this.idioma ( )
        end
        --log.message ( "estado: "..this.currentState ( ) )
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
