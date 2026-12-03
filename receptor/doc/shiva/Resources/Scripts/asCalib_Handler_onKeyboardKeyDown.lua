--------------------------------------------------------------------------------
--  Handler.......... : onKeyboardKeyDown
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function asCalib.onKeyboardKeyDown ( kKeyCode )
--------------------------------------------------------------------------------
    
    if (kKeyCode==input.kKeyLAlt or kKeyCode==input.kKeyRAlt) then this.alt(true) end
    
    if (kKeyCode==input.kKeyLControl or kKeyCode==input.kKeyRControl) then this.ctrl(this.ctrl()*10) end
    if (kKeyCode==input.kKeyLShift or kKeyCode==input.kKeyRShift) then this.ctrl(this.ctrl()*0.1) end
   
    if (kKeyCode==input.kKeyC and this.alt() and (not this.calibrandoVista ( )) ) then
        this.calibrando ( not this.calibrando ( ) )
        log.message ( "calibrando camara:")
        log.message ( this.calibrando ( ) )
        if (this.calibrando ( )) then
            -- iniciar calibracion
            hud.newTemplateInstance ( this.getUser ( ), "hudCalib", "hudCalib" )
            this.seleccion ( "sin seleccion" )
        else
            -- finalizar calibracion
            this.saveConfig ( ) -- auto-save
            hud.destroyTemplateInstance ( this.getUser ( ), "hudCalib" )
        end
        this.sendEvent ( "onSetCalibration", this.calibrando ( ) )
    end
    if (kKeyCode==input.kKeyV and this.alt() and (not this.calibrando ( )) ) then
        this.calibrandoVista ( not this.calibrandoVista ( ) )
        log.message ( "calibrando vista:")
        log.message ( this.calibrandoVista ( ) )
        if (this.calibrandoVista ( )) then
            -- iniciar calibracion
            hud.newTemplateInstance ( this.getUser ( ), "hudCalibVista", "hudCalib" )
            this.seleccion ( "sin seleccion" )
        else
            -- finalizar calibracion
            this.saveConfig ( ) -- auto-save
            hud.destroyTemplateInstance ( this.getUser ( ), "hudCalib" )
        end
        this.sendEvent ( "onSetCalibration", this.calibrandoVista ( ) )
    end
	
    if (this.calibrando ( )) then -- teclas calibrando
        if (kKeyCode==input.kKey1) then this.seleccion ( "1" ) end
        if (kKeyCode==input.kKey2) then this.seleccion ( "2" ) end
        if (kKeyCode==input.kKey3) then this.seleccion ( "3" ) end
        if (kKeyCode==input.kKey4) then this.seleccion ( "4" ) end
        if (kKeyCode==input.kKey5) then this.seleccion ( "5" ) end
        if (kKeyCode==input.kKey6) then this.seleccion ( "6" ) end
        if (kKeyCode==input.kKey7) then this.seleccion ( "7" ) end
        if (kKeyCode==input.kKey8) then this.seleccion ( "8" ) end
        if (kKeyCode==input.kKey9) then this.seleccion ( "9" ) end
        if (kKeyCode==input.kKeyU) then this.seleccion ( "U" ) end
        
        hud.setLabelText ( hud.getComponent ( this.getUser ( ), "hudCalib.info" ), "Seleccion: "..this.seleccion ( ) )       
        local s=this.seleccion ( )
        if (s=="1" or s=="2" or s=="3" or s=="4" or s=="5" or s=="6" or s=="7" or s=="8" or s=="9") then
            local step=this.camaraStep()*this.ctrl ( )
            -- mover puntos de camara
            if (kKeyCode==input.kKeyRight) then this.moverCamara(s,step,0) end
            if (kKeyCode==input.kKeyLeft) then this.moverCamara(s,-step,0) end
            if (kKeyCode==input.kKeyUp) then this.moverCamara(s,0,step) end
            if (kKeyCode==input.kKeyDown) then this.moverCamara(s,0,-step) end
        end
        
        if (s=="U") then --ajustar umbrales de luz de camara
            local step=this.umbralStep ( )*this.ctrl ( )
            if (kKeyCode==input.kKeyRight) then this.umbralWidth(this.umbralWidth ( )+step) end
            if (kKeyCode==input.kKeyLeft) then this.umbralWidth(this.umbralWidth ( )-step) end
            if (kKeyCode==input.kKeyUp) then this.umbralOffset(this.umbralOffset ( )+step) end
            if (kKeyCode==input.kKeyDown) then this.umbralOffset(this.umbralOffset ( )-step) end
            if (kKeyCode==input.kKeyBackspace) then --reset values
                this.umbralOffset ( 0 )
                this.umbralWidth ( 0.1 )
            end
            -- aplicacion inmediata
            this.sendEvent ( "onSaveConfig", "U", this.umbralOffset ( ), this.umbralWidth ( ) )
        end
        
        if (kKeyCode==input.kKeySpace and this.alt()) then this.sendEvent("onSetCalibration",true) end --recargar config
    end  -- calibrando camara
    
    if (this.calibrandoVista( )) then -- teclas calibrando Vista
        if (kKeyCode==input.kKeyI) then this.seleccion ( "I" ) end
        if (kKeyCode==input.kKeyO) then this.seleccion ( "O" ) end
        if (kKeyCode==input.kKeyK) then this.seleccion ( "K" ) end
        if (kKeyCode==input.kKeyL) then this.seleccion ( "L" ) end  
        if (kKeyCode==input.kKeyS) then this.seleccion ( "S" ) end
        if (kKeyCode==input.kKeyD) then this.seleccion ( "D" ) end
        if (kKeyCode==input.kKeyF) then this.seleccion ( "F" ) end
        if (kKeyCode==input.kKeyR) then this.seleccion ( "R" ) end
        
        hud.setLabelText ( hud.getComponent ( this.getUser ( ), "hudCalib.info" ), "Seleccion: "..this.seleccion ( ) )       
        local s=this.seleccion ( )
        if (s=="I" or s=="O" or s=="K" or s=="L") then -- mover vista proyector
            local step=this.vistaStep()*this.ctrl ( )
            if (kKeyCode==input.kKeyRight) then this.moverVertice(0,step,0) end
            if (kKeyCode==input.kKeyLeft) then this.moverVertice(0,-step,0) end
            if (kKeyCode==input.kKeyUp) then this.moverVertice(step,0,0) end
            if (kKeyCode==input.kKeyDown) then this.moverVertice(-step,0,0) end
        end
        if (s=="S") then --ajustar scala ejes
            local step=this.ejesStep( )*this.ctrl ( )
            if (kKeyCode==input.kKeyRight) then this.factorX(this.factorX ( )+step) end
            if (kKeyCode==input.kKeyLeft) then this.factorX(this.factorX ( )-step) end
            if (kKeyCode==input.kKeyUp) then this.factorY(this.factorY ( )+step) end
            if (kKeyCode==input.kKeyDown) then this.factorY(this.factorY ( )-step) end
            if (kKeyCode==input.kKeyBackspace) then --reset values
                this.factorX ( 1 )
                this.factorY ( 1 )
            end
            user.sendEvent ( this.getUser ( ), "aiMain", "onSetFactors", this.factorX ( ), this.factorY ( ) )
        end
        if (s=="D") then --ajustar desplazamiento (offset) ejes
            local step=this.offsetStep( )*this.ctrl ( )
            if (kKeyCode==input.kKeyRight) then this.despX(this.despX ( )+step) end
            if (kKeyCode==input.kKeyLeft) then this.despX(this.despX ( )-step) end
            if (kKeyCode==input.kKeyUp) then this.despY(this.despY ( )+step) end
            if (kKeyCode==input.kKeyDown) then this.despY(this.despY ( )-step) end
            if (kKeyCode==input.kKeyBackspace) then --reset values
                this.despX ( 0 )
                this.despY ( 0 )
            end
            user.sendEvent ( this.getUser ( ), "aiMain", "onSetOffsets", this.despX ( ), this.despY ( ) )
        end
        if (s=="F") then --ajustar scala fichas y huecos
            local step=this.ejesStep( )*this.ctrl ( )
            if (kKeyCode==input.kKeyRight) then this.escalaFicha(this.escalaFicha ( )+step) end
            if (kKeyCode==input.kKeyLeft) then this.escalaFicha(this.escalaFicha ( )-step) end
            if (kKeyCode==input.kKeyUp) then this.escalaHueco(this.escalaHueco ( )+step) end
            if (kKeyCode==input.kKeyDown) then this.escalaHueco(this.escalaHueco ( )-step) end
            if (kKeyCode==input.kKeyBackspace) then --reset values
                this.escalaFicha ( 1 )
                this.escalaHueco ( 1 )
            end
            user.sendEvent ( this.getUser ( ), "aiMain", "onSetEscalas", this.escalaFicha ( ), this.escalaHueco ( ) )
        end
        
        if (s=="R") then --ajustar distorsion radial
            local step=this.stepR( )*this.ctrl ( )
            if (kKeyCode==input.kKeyRight) then this.rx(this.rx ( )+step) end
            if (kKeyCode==input.kKeyLeft) then this.rx(this.rx ( )-step) end
            if (kKeyCode==input.kKeyUp) then this.ry(this.ry ( )+step) end
            if (kKeyCode==input.kKeyDown) then this.ry(this.ry ( )-step) end
            if (kKeyCode==input.kKeyBackspace) then --reset values
                this.rx ( 0 )
                this.ry ( 0 )
            end
            user.sendEvent ( this.getUser ( ), "aiMain", "onSetRadial", this.rx ( ), this.ry ( ) )
        end
        
        if (kKeyCode==input.kKeySpace and this.alt()) then this.sendEvent("onSetCalibration",true) end --recargar config
    end -- calibrando vista
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
