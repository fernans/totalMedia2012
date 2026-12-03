--------------------------------------------------------------------------------
--  Handler.......... : onEnterFrame
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onEnterFrame (  )
--------------------------------------------------------------------------------
	    
    -- salir si ha pasado "pressQuitLimit" frames pulsandose la tecla de salida
    if (this.pressQuitFlag ( )) then
        this.pressQuit ( this.pressQuit ( )+1)
        if (this.pressQuit ( )>this.pressQuitLimit ( )) then
            user.sendEvent ( application.getCurrentUser ( ), "aiMain", "onQuit" )    
        end
    else
        this.pressQuit ( 0 );
    end
    
    -- mostrar info
    local str=""
    if (this.showInfo ( )) then
        for id=1, 8 do
            local obj = table.getAt ( this.objetos ( ), id )
            if (obj) then
                if (object.isVisible ( obj )) then
                    local x,y,z = object.getTranslation ( obj, object.kGlobalSpace )
                    local rx,ry,rz = object.getRotation ( obj, object.kGlobalSpace )
                    str=str.."ID "..id..": x:"..string.format ("%+0.02f",x).." y:"..string.format ("%+0.02f",y).." z:"..string.format ("%+0.02f",z)
                    str=str.."   rx:"..string.format ("%+0.02f",rx).." ry:"..string.format ("%+0.02f",ry).." rz:"..string.format ("%+0.02f",rz).."\n"
                else
                    str=str.."\n"
                end
            end
        end
        local info=hud.getComponent ( this.getUser ( ), "__.info" )
        if (info) then
            hud.setLabelText ( info, str )
        end
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
