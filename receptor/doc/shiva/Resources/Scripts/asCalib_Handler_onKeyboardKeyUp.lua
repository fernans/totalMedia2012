--------------------------------------------------------------------------------
--  Handler.......... : onKeyboardKeyUp
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function asCalib.onKeyboardKeyUp ( kKeyCode )
--------------------------------------------------------------------------------
	
    if (kKeyCode==input.kKeyLControl or kKeyCode==input.kKeyRControl) then this.ctrl (1) end
    if (kKeyCode==input.kKeyLShift or kKeyCode==input.kKeyRShift) then this.ctrl (1) end
	if (kKeyCode==input.kKeyLAlt or kKeyCode==input.kKeyRAlt) then this.alt(false) end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
