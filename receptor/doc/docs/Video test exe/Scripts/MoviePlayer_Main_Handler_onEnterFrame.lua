--------------------------------------------------------------------------------
--  Handler.......... : onEnterFrame
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function MoviePlayer_Main.onEnterFrame (  )
--------------------------------------------------------------------------------
	
    -- Update progress bar
    --
    local hMovie    = hud.getComponent ( this.getUser ( ), "MoviePlayer.Movie" )
    local hProgress = hud.getComponent ( this.getUser ( ), "MoviePlayer.Progress" )
    
    if ( hMovie ~= nil and hProgress ~= nil )
    then
        hud.setProgressValue ( hProgress, hud.getMoviePlaybackProgress ( hMovie ) )        
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
