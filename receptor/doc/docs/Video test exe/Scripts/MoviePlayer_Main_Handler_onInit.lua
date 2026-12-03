--------------------------------------------------------------------------------
--  Handler.......... : onInit
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function MoviePlayer_Main.onInit (  )
--------------------------------------------------------------------------------
	
    --Load CornellBox scene
    application.setCurrentUserScene ( "MoviePlayer" )
    

    -- Create HUD
	hud.newTemplateInstance ( this.getUser ( ), "MoviePlayer", "MoviePlayer" )
	
    --start the download of the movie
    --cache.addFile ( "HOME_HD.ogg", "http://developer.stonetrip.com/tuto/VideoStreaming/HOME.dat" )
    cache.addFile ( "HOME_HD.ogg", "file:///c:/Bunny.ogg" )
    
    
    local hMovie = hud.getComponent ( this.getUser ( ), "MoviePlayer.Movie" )
    
    if ( hMovie ~= nil )
    then
        hud.setMovieClip ( hMovie, "HOME_HD" )
        hud.callAction   ( this.getUser ( ), "MoviePlayer.PlayMovie" )
    end
    
    --Get the cornellBox from its tag in the scene
    local hScene = application.getCurrentUserScene ( )
    if ( hScene )
    then
        
        --local hCornellBox = scene.getTaggedObject ( hScene, "Object_CornellBox" )
        --if ( hCornellBox )
        --then        
         --   --override the blue wall (subset 1)
         --   shape.overrideMeshSubsetMaterialEffectMap0  ( hCornellBox, 0, "HOME_HD", shape.kMapTypeMovie )               
         --   shape.playMeshSubsetMaterialEffectMap0Movie ( hCornellBox, 0 )
       -- end
       
               local hCornellBox11 = scene.getTaggedObject ( hScene, "pantalla11" )
        if ( hCornellBox11 )
        then        
            --override the blue wall (subset 1)
            shape.overrideMeshSubsetMaterialEffectMap0  ( hCornellBox11, 0, "HOME_HD", shape.kMapTypeMovie )               
            shape.playMeshSubsetMaterialEffectMap0Movie ( hCornellBox11, 0 )
        end
        
        local hCornellBox12 = scene.getTaggedObject ( hScene, "pantalla12" )
        if ( hCornellBox12 )
        then        
            --override the blue wall (subset 1)
            shape.overrideMeshSubsetMaterialEffectMap0  ( hCornellBox12, 0, "HOME_HD", shape.kMapTypeMovie )               
            shape.playMeshSubsetMaterialEffectMap0Movie ( hCornellBox12, 0 )
        end
        
        local hCornellBox13 = scene.getTaggedObject ( hScene, "pantalla13" )
        if ( hCornellBox13 )
        then        
            --override the blue wall (subset 1)
            shape.overrideMeshSubsetMaterialEffectMap0  ( hCornellBox13, 0, "HOME_HD", shape.kMapTypeMovie )               
            shape.playMeshSubsetMaterialEffectMap0Movie ( hCornellBox13, 0 )
        end

        local hCornellBox21 = scene.getTaggedObject ( hScene, "pantalla21" )
        if ( hCornellBox21 )
        then        
            --override the blue wall (subset 1)
            shape.overrideMeshSubsetMaterialEffectMap0  ( hCornellBox21, 0, "HOME_HD", shape.kMapTypeMovie )               
            shape.playMeshSubsetMaterialEffectMap0Movie ( hCornellBox21, 0 )
        end
        
        local hCornellBox22 = scene.getTaggedObject ( hScene, "pantalla22" )
        if ( hCornellBox22 )
        then        
            --override the blue wall (subset 1)
            shape.overrideMeshSubsetMaterialEffectMap0  ( hCornellBox22, 0, "HOME_HD", shape.kMapTypeMovie )               
            shape.playMeshSubsetMaterialEffectMap0Movie ( hCornellBox22, 0 )
        end
        
        local hCornellBox23 = scene.getTaggedObject ( hScene, "pantalla23" )
        if ( hCornellBox23 )
        then        
            --override the blue wall (subset 1)
            shape.overrideMeshSubsetMaterialEffectMap0  ( hCornellBox23, 0, "HOME_HD", shape.kMapTypeMovie )               
            shape.playMeshSubsetMaterialEffectMap0Movie ( hCornellBox23, 0 )
        end
        
    end
    

    
    

--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
