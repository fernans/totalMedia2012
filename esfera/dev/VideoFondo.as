package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.net.NetConnection;
	import flash.net.NetStream;
	
	public class VideoFondo extends MovieClip {
		
		private var connection:NetConnection;
		private var stream:NetStream;
		
		public function VideoFondo() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event=null) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			// video
			connection = new NetConnection();
			connection.connect(null);
			stream = new NetStream(connection);
			stream.client=this;
			video.attachNetStream(stream);
			stream.bufferTime=0;
			stream.receiveAudio(false);
			stream.receiveVideo(true);
			stream.play("TEXTURA_BOLA.f4v");
		}
		
		// control del video
		public function onMetaData(infoObject:Object):void
		{
			/*  // no necesitamos la info
			 if(infoObject.duration != null)
			 {
				  trace("our video is "+infoObject.duration+" seconds long");
			 }
		 
			 if(infoObject.height != null && infoObject.width != null)
			 {
				  trace("our video is "+infoObject.height+"x"+infoObject.width+" pixels");
		 
				  // here you want to resize your video object to match there dimensions
				  //video.height = infoObject.height;
				  //video.width = infoObject.width;
				  // for example
			 }
			//*/
		}
		public function onPlayStatus(info:Object):void {
			trace("onStatus: "+info.code);
		  	if (info.code == "NetStream.Play.Complete") {
		  		stream.seek(0);
		  	}
		};
		
	}
	
}
