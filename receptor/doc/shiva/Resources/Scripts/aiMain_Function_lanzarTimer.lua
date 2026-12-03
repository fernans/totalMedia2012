--------------------------------------------------------------------------------
--  Function......... : lanzarTimer
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.lanzarTimer ( tiempoLimite )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--
    if (tiempoLimite == nil) then tiempoLimite=3*60 end
    this.tiempoOrig ( system.getTimeOfDay ( )+tiempoLimite )
    
    this.tiempo(this.tiempoOrig ( )-system.getTimeOfDay ( ))
    this.tiempoToText ( this.tiempo ( ), hud.getComponent ( this.getUser ( ), "tiempo.tiempo" ))
    
    log.message ( "lanzarTimer : "..system.getTimeOfDay ( ).." + "..tiempoLimite.." = "..this.tiempoOrig ( ) )
    this.postEvent ( 0.5, "onTiempo" )
    
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
