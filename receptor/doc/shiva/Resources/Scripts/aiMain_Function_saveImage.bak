--------------------------------------------------------------------------------
--  Function......... : saveImage
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.saveImage ( )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--
    --local current = application.getOption ( application.kOptionFullscreen )
	--application.setOption ( application.kOptionFullscreen, 1-current )
    
    -- info window
    local hUser=application.getCurrentUser ( )
    local save = hud.getComponent ( hUser, "save.lbSaved" )
    if (this.showCode ( )) then --el codigo se está mostrando
        --esconder el codigo, nada mas
        hud.setComponentOpacity ( save, 0)
        this.showCode (false)
    else
        local wx,wy = system.getCurrentScreenResolution ( )
        application.saveCurrentUserViewportToTexture ( "file.jpg", wx, wy )
        --local fecha=string.format ("%2d%2d%2d",system.getYear ( ),system.getMonth ( ),system.getDayOfMonth ( ))
        
        local anyo=string.getSubString((""..system.getYear()),0,4)
        local mes=string.getSubString(""..(system.getMonth ( )+101),1,2)
        local dia=string.getSubString(""..(system.getDayOfMonth ( )+100),1,2)
        local fecha=anyo..mes..dia
        
        
        local segundos=system.getTimeOfDay ( )
        local minutos=math.floor(segundos/60)
        segundos=segundos-(minutos*60)
        local horas=math.floor ( minutos/60 )
        minutos=minutos-(horas*60)
        --local hora=string.format ( "%2d%2d%2d",horas,minutos,segundos )
        local hora=horas..minutos..segundos
        
        local name=this.prefijo ( ).."-"..fecha.."-"..hora
        cache.sendFile ( "file.jpg", "file://"..system.getDocumentsDirectory ( ).."/"..name..".jpg" )

        hud.setLabelText ( save, "Guardado:\n"..name)
        hud.setComponentOpacity ( save, 255 )
        this.showCode (true)
        --if (hud.isActionRunning ( hUser, "save.HideMe" )) then
        --    hud.stopAction ( hUser, "save.HideMe" )
        --end
        --hud.callAction ( hUser, "save.HideMe" )
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
