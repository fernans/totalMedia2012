--------------------------------------------------------------------------------
--  Function......... : numToTecla
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.numToTecla ( i, shift )
--------------------------------------------------------------------------------
    
    -- traduzco indice (0..8)
    -- a tecla de pantalla (zxcvbnmk)
    if (shift==true) then
        if (i==0) then return "Z" end
        if (i==1) then return "X" end
        if (i==2) then return "C" end
        if (i==3) then return "V" end
        if (i==4) then return "B" end
        if (i==5) then return "N" end
        if (i==6) then return "M" end
        if (i==7) then return "K" end
    else
        if (i==0) then return "z" end
        if (i==1) then return "x" end
        if (i==2) then return "c" end
        if (i==3) then return "v" end
        if (i==4) then return "b" end
        if (i==5) then return "n" end
        if (i==6) then return "m" end
        if (i==7) then return "k" end
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
