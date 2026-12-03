--------------------------------------------------------------------------------
--  Handler.......... : onKeyboardKeyUp
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onKeyboardKeyUp ( kKeyCode )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	-- This handler is called when a keyboard key is released.
	--
    if (kKeyCode == input.kKey7 or kKeyCode == input.kKeyHome) then
        this.pressQuitFlag ( false )
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
