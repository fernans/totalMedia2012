--------------------------------------------------------------------------------
--  Handler.......... : onContinuar
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onContinuar (  )
--------------------------------------------------------------------------------

    local current=this.currentState ( )
    
    if (current=="standBy") then
        this.idioma ( )
    end
    
    if (current=="idioma") then
        this.videoIntro ( )
    end
    
	if (current=="videoIntro") then
        this.juego1()
    end
    
    if (current=="juego1") then
        this.video2()
    end
    
    if (current=="video2") then
        this.juego2()
    end
    
    if (current=="juego2") then
        this.video3()
    end
    
    if (current=="video3") then
        this.juego3()
    end
    
    if (current=="juego3") then
        this.videoFin()
    end
    
    if (current=="videoFin") then
        this.standBy()
    end
    
    log.message ( "onContinuar :: "..current.." > "..this.currentState ( ) )
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
