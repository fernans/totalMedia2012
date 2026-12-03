--------------------------------------------------------------------------------
--  Handler.......... : onSetTrans
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function aiMain.onSetTrans ( id,tx,ty,tz, _rx,_ry,_rz)
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	--
    
    local velMin = 0.5

    local obj = table.getAt ( this.objetos ( ), id )
    if (obj) then
        --log.message ( "("..id..") "..tx..","..ty..","..tz.." [".._rx..",".._ry..",".._rz.."]" )
        tx=tx
        ty=ty
        tz=-10  -- profundidad fija
        _rx,_ry,_rz=180,0,-_rz
        -- aplicar factores de escalar por eje (para compensar distorsion hacia los bordes)
        tx=tx*this.factorX ( ) -- tx viene de 0..1 y la ty tambien
        ty=ty*this.factorY ( ) -- pero la proporcion original no es cuadrada (sino la del area de camara)
        
        -- distorsion radial
        local r2 = (tx*tx)+(ty*ty)
        tx=tx*(1+this.rx( )*r2)
        ty=ty*(1+this.ry( )*r2)
        
        -- offset de cero (centro de ficha)
        tx=tx+this.offsetX ( )
        ty=ty+this.offsetY ( )
        
        --mostar original
        --log.message ( "(original) "..tx..","..ty..","..tz.." [".._rx..",".._ry..",".._rz.."]" )
        
        -- obtener situacion anterior
        --local objPast=table.getAt ( this.objetosPast ( ), id )
        local px,py,pz=object.getTranslation ( obj, object.kGlobalSpace )
        local prx,pry,prz=object.getRotation ( obj, object.kGlobalSpace )
        prx,pry,prz=-prx,-pry,-prz  -- se obtienen los ejes en orden contrario
        
        --mostar anterior
        --log.message ( "(anterior) "..px..","..py..","..pz.." ["..prx..","..pry..","..prz.."]" )
        
        -- siempre predecir (nivel 2)
        if (object.isVisible(obj)) then
        
            -- rotacion, suavizando con las anteriores
            --_rx,_ry,_rz=(_rx+prx)*0.5,(_ry+pry)*0.5,(_rz+prz)*0.5
            --_rz=(_rz+prz)*0.5
            
            local vx,vy,vz=math.vectorSubtract(tx,ty,0,px,py,0) -- la Z no cuenta
            --local vel=math.vectorLength ( vx,vy,vz )
            --local nivel=math.clamp( math.abs (vel)/velMin,0.5,1.5 )
            --log.message ( vel.."/"..velMin.."="..nivel )
            --vx,vy,vz=math.vectorScale ( vx,vy,vz, nivel )
            --tx,ty,tz=math.vectorAdd ( px,py,pz,vx,vy,vz )

            local nivelx=math.clamp ( math.abs (vx)/velMin, 0.5,1.5 ) -- suavizado...predicion
            tx=px+vx*nivelx
            local nively=math.clamp ( math.abs (vy)/velMin, 0.5,1.5 )
            ty=py+vy*nively

        end
        
        --[[
        if (object.isVisible (obj)) then            
            -- calcular nuevas coordenas
            -- rotacion, suavizando con las anteriores
            _rx,_ry,_rz=(_rx+prx)*0.5,(_ry+pry)*0.5,(_rz+prz)*0.5
            -- posicion, predeccion segun velocidad
            local dx,dy,dz=math.vectorSubtract ( tx,ty,tz, px,py,pz )
            local vel=math.vectorLength( dx,dy,dz )
            vel=vel/application.getLastFrameTime ( )
            local nivel=1
            if (vel>velMin) then
                nivel=(vel)/(velMin)
            --else
            --    nivel=1
            end
            --local nivel=vel/velMin -- =1  ...  < 0..1  ...   > 1..n
            log.message ( vel.."/"..velMin.."="..nivel )
            --nivel=((nivel-1)*0.5)+1
            --nivel=math.clamp ( nivel, 0,2 )
            tx,ty,tz=px+dx*nivel,py+dy*nivel,pz+dz*nivel
            -- posicionar en las nuevas coordenadas
        end
        --]]
        
        -- guardar nueva situacion en objeto objPast
        --object.setTranslation ( objPast, tx,ty,tz, object.kGlobalSpace )
        --object.resetRotation ( objPast, object.kGlobalSpace )
        --object.rotate ( objPast, 0,0, _rz, object.kLocalSpace )
        --object.rotate ( objPast, 0,_ry, 0, object.kLocalSpace )
        --object.rotate ( objPast, _rx, 0,0, object.kLocalSpace )
        
        --mostar nueva
        --log.message ( "( nueva  ) "..tx..","..ty..","..tz.." [".._rx..",".._ry..",".._rz.."]" )
        
        object.setTranslation ( obj, tx,ty,tz, object.kGlobalSpace )
        object.resetRotation ( obj, object.kGlobalSpace )
        object.rotate ( obj, 0,0, _rz, object.kLocalSpace )
        object.rotate ( obj, 0,_ry, 0, object.kLocalSpace )
        object.rotate ( obj, _rx, 0,0, object.kLocalSpace )
        
        --log.message ( "------------" )
    --else
        --log.message ( "no obj: "..id )
    end
	
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
