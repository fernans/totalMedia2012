--------------------------------------------------------------------------------
--  State............ : videoFin
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.videoFin_onEnter ( )
--------------------------------------------------------------------------------
	
    this.sendEvent ( "onEnviarTecla", "a" ) --avanzar (desde juego3 a videoFin)
	this.currentState ( "videoFin" )
    
    this.ocultarFichas ( )
    -- esperar a que acabe el video para continuar
    
    -- tiempo conocido?
    --user.postEvent ( this.getUser ( ), 84, "aiMain", "onContinuar" )
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
