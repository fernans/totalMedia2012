--------------------------------------------------------------------------------
--  Function......... : moverCamara
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function asCalib.moverCamara ( id, mx, my)
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--
    local name="hudCalib.corner"..id
	local c=hud.getComponent ( this.getUser ( ), name )
    if (c~=nil) then
        local x,y = hud.getComponentPosition ( c )
        x=x+mx; y=y+my;
        hud.setComponentPosition ( c, x,y )
        -- mover cercanos
        if (id=="1" or id=="3") then
            this.moverCamara ("2", mx/2, my/2)
        end
        if (id=="7" or id=="9") then
            this.moverCamara ("8", mx/2, my/2)
        end
        if (id=="1" or id=="7") then
            this.moverCamara ("4", mx/2, my/2)
        end
        if (id=="3" or id=="9") then
            this.moverCamara ("6", mx/2, my/2)
        end
        if (id=="2" or id=="4" or id=="6" or id=="8") then
            this.moverCamara ("5", mx/4, my/4)
        end
        
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
