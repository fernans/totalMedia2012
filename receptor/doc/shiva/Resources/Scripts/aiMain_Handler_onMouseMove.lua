--------------------------------------------------------------------------------
--  Handler.......... : onMouseMove
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onMouseMove ( nPointX, nPointY, nDeltaX, nDeltaY, nRayPntX, nRayPntY, nRayPntZ, nRayDirX, nRayDirY, nRayDirZ )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	-- This handler is called when the mouse is moved.
	--
	
    this.sendEvent ( "onSetTrans", 0, -nPointX, nPointY, 10, 0,0,0 )
    this.sendEvent ( "onSetTrans", 1, -nPointX, nPointY, 10, 0,0,0 )
    
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
