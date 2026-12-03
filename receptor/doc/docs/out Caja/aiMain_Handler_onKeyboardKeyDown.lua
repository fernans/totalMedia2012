--------------------------------------------------------------------------------
--  Handler.......... : onKeyboardKeyDown
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onKeyboardKeyDown ( kKeyCode )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	-- This handler is called when a keyboard key is pressed.
	--
	if (kKeyCode == input.kKeyReturn) then
        this.saveImage (  )
    end
    
    if (kKeyCode == input.kKey7 or kKeyCode == input.kKeyHome) then
        this.pressQuitFlag (true )
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
