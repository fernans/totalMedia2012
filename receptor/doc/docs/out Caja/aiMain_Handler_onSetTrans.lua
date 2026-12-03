--------------------------------------------------------------------------------
--  Handler.......... : onSetTrans
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onSetTrans ( tx,ty,tz, rx,ry,rz)
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--

    local obj2=application.getCurrentUserSceneTaggedObject ( "micaja" )
      if (obj2) then
        --** tx=-tx
        --** tz=-tz
        --** tx=tx*this.factorX ( )
        --** ty=ty*this.factorY ( )
        rz=180-rz
        object.setVisible ( obj2, true )
        object.setTranslation ( obj2, tx, ty, -8, object.kGlobalSpace )
        object.resetRotation ( obj2, object.kGlobalSpace )
        object.rotate ( obj2, 0,0, rz, object.kLocalSpace )
      end
     
    local obj=application.getCurrentUserSceneTaggedObject ( "etiqueta" )
    
    if (obj) then
        this.loosed ( 0 )
        object.setVisible ( obj, false )
        --** tx=-tx
        --** tz=-tz
        
        --** rx=180+rx
        --** ry=-ry
        --** rz=180-rz
    
        -- aplicar factores de escalar por eje (para compensar distorsion hacia los bordes)
        --** tx=tx*this.factorX ( )
        --** ty=ty*this.factorY ( )
        
        --** object.setTranslation ( obj, tx, ty, -8, object.kGlobalSpace )
        
        --** object.setTranslation ( obj, tx,ty,tz, object.kGlobalSpace )
        --** object.resetRotation ( obj, object.kGlobalSpace )
        --** object.rotate ( obj, 0,0, rz, object.kLocalSpace )
        --** object.rotate ( obj, 0,ry, 0, object.kLocalSpace )
        --** object.rotate ( obj, rx, 0,0, object.kLocalSpace )

        -- ajustar textura
        -- coordenadas de los objetos (panel... y p1 p2)
        --**  local panel = application.getCurrentUserSceneTaggedObject ( "panel" )
        --**  local p1=application.getCurrentUserSceneTaggedObject ( "p1" )
        --**  local p2=application.getCurrentUserSceneTaggedObject ( "p2" )
        --**  local px,py,pz = object.getTranslation ( panel, object.kGlobalSpace )
        --**  local p1x,p1y,p1z = object.getTranslation ( p1, object.kGlobalSpace )
        --**  local p2x,p2y,p2z = object.getTranslation ( p2, object.kGlobalSpace )
        -- coordenadas en 2D (proyeccion de camara)
        --**  local cam=application.getCurrentUserActiveCamera ( )
         --** local vcx, vcy = camera.projectPoint ( cam, px, py, pz  )
         --** local v1x, v1y = camera.projectPoint ( cam, p1x,p1y,p1z )
         --** local v2x, v2y = camera.projectPoint ( cam, p2x,p2y,p2z )
        
        --corregir aspect.ratio
         --** local wx,wy = system.getCurrentScreenResolution ( )
        
        -- distancia entre puntos de referencia p1 y p2 (para escala de textura)
         --** local vdx,vdy = math.abs (v1x-v2x), math.abs (v1y-v2y)
         --** vdx=wx*vdx/wy -- correccion de coordenadas (a cuadradas 0..1)
         --** local dist2d = math.vectorLength ( vdx,vdy,0 )/2

        --** shape.setMeshSubsetMaterialEffectMap0AdditionalUVScale ( panel, 0, dist2d, dist2d )
    
        -- posicion del centro (panel)para offset de textura
           --** vcx=vcx*(1360/1024) --1024 es el ancho cuando ajustamos el alto de 480 a 768
        -- vcy=vcy*(768/768) -- 768 es el alto  cuando ajustamos el alto de 480 a 768
        
         --** shape.setMeshSubsetMaterialEffectMap0AdditionalUVOffset ( panel, 0, (vcx-dist2d)/2+0.5 , (vcy-dist2d)/2+0.5 )

        -- debug window
        --local label = hud.getComponent ( application.getCurrentUser ( ), "_.texto" )
        --hud.setLabelText ( label, "ID: "..id.."\nx: "..px.."\ny :"..py.."\ndist2: "..dist2d.."\n\naspect: "..aspect )

        
    end
    

	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
