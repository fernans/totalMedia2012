--------------------------------------------------------------------------------
--  Handler.......... : onSetId
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onSetId ( id )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--
    if (not this.showCode ( )) then --no tomar etiquetas, si se esta mostrando el codigo de la ultima captura
        local obj=application.getCurrentUserSceneTaggedObject ( "etiqueta" )
        if (obj) then
            -- info window
            local hUser=application.getCurrentUser ( )
            --** local save = hud.getComponent ( hUser, "save.lbSaved" )
            --** hud.setLabelText ( save, "OK #"..id)
            --** hud.setComponentOpacity ( save, 255 )
            --** hud.stopAction ( hUser, "save.HideMe" )
            --** hud.callAction ( hUser, "save.HideMe" )

            -- checkeo que la textura ID existe (y está cargada)
            --** local status = cache.getFileStatus ( "textura"..id..".ogg"  )
            --** if (status<1) then
            --**     hud.setLabelText ( save, "#"..id.." no encontrado" )
            --** else
                -- debug window
                --local label = hud.getComponent ( hUser , "_.texto" )
                --hud.setLabelText ( label, "ID: "..id)
                
                -- ajustar textura
                --** local panel = application.getCurrentUserSceneTaggedObject ( "panel" )
            
                --** shape.overrideMeshMaterialEffectMap0 ( panel, "textura"..id, shape.kMapTypeMovie )
            --** end
        end	
    end
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
