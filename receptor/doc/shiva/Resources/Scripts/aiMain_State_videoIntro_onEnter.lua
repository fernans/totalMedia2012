--------------------------------------------------------------------------------
--  State............ : videoIntro
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.videoIntro_onEnter ( )
--------------------------------------------------------------------------------
    -- this.sendEvent ( "onEnviarTecla", "a" ) --avanzar -- idioma ya ha hecho el avance
    this.currentState ( "videoIntro") 
    
	this.ocultarFichas ( )
    -- esperar a que acabe el video para continuar
    
    -- tiempo conocido?
    --user.postEvent ( this.getUser ( ), 104, "aiMain", "onContinuar" )

--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
