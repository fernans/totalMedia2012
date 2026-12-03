package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.events.KeyboardEvent;
	import flash.display.Stage;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.display.StageAlign;
	import flash.ui.Mouse;
	
	import org.tuio.*;
	import org.tuio.gestures.*;
	import org.tuio.connectors.*;
	import org.tuio.debug.*;
	import org.tuio.TouchEvent;
	import org.tuio.mouse.*;
	import com.greensock.TweenNano;
	
	import flash.display.Loader;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.xml.XMLDocument;
	import flash.xml.XMLNode;
	import flash.net.Socket;
	import flash.events.IOErrorEvent;
	import flash.events.SecurityErrorEvent;

	
	public class Esfera extends MovieClip {
		
		private static const DEBUG:Boolean=false;
		private static const MOUSE:Boolean=true;
		
		private static const LIMITE:Number=500;
		private var lc:Boolean = true;
		private var tc:TuioClient;
		private var tmanager:TuioManager;
		
		private var loader:Loader = new Loader();
		private var click:MovieClip;
		
		private var oldX:Number=0;	// posicion anterior (para margen)
		private var oldY:Number=0;	// posicion anterior (para margen)
		private var oldR:Number=0;	// orientacion anterior (de la esfera)
		private var botonInercia:Number=0;
		private var touchId:Number=NaN; 	// id del dedo que lo agarra
		private var numTouchs:Number=0;
		private var listTouchs:Array=new Array();
		
		// config
		private var xmlloader:URLLoader;
		private var config_click_x:Number=0;
		private var config_click_y:Number=0;
		private var config_click_r:Number=0;
		private var config_click_tecla:Number=0;
		private var config_avance_x:Number=0;
		private var config_avance_y:Number=0;
		private var config_avance_r:Number=0;
		private var config_avance_dist:Number=0;
		private var config_avance_tecla:Number=0;
		private var config_retroceso_x:Number=0;
		private var config_retroceso_y:Number=0;
		private var config_retroceso_r:Number=0;
		private var config_retroceso_dist:Number=0;
		private var config_retroceso_tecla:Number=0;
		private var config_server_ip:String="127.0.0.1";
		private var config_server_port:Number=1234;
		
		// envio de teclas
		private var conexion:Socket;
		
		public function Esfera() {
			// constructor code
			trace("-----INIT-----");
			addEventListener(Event.ADDED_TO_STAGE, added);
		}
		
		public function added(e:Event=null) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			
			// cargar configuracion xml
			xmlloader=new URLLoader();
			xmlloader.addEventListener(Event.COMPLETE, cargarXML);
			xmlloader.load(new URLRequest("config.xml"));
		}
		
		public function cargarXML(e:Event=null) {
			xmlloader.removeEventListener(Event.COMPLETE, cargarXML);
			trace("cargando xml...");
			
			var doc:XMLDocument=new XMLDocument(xmlloader.data);
			var currentNode:XMLNode=doc.firstChild;
			currentNode=currentNode.firstChild; // primer hijo del doc general
			while (currentNode!=null) {
				if (currentNode.localName=="click") {
					if (currentNode.attributes.x!=null) config_click_x=Number(currentNode.attributes.x);
					if (currentNode.attributes.y!=null) config_click_y=Number(currentNode.attributes.y);
					if (currentNode.attributes.r!=null) config_click_r=Number(currentNode.attributes.r);
					if (currentNode.attributes.tecla!=null) {
						var sClickTecla:String=String(currentNode.attributes.tecla);
						config_click_tecla=Number(sClickTecla); // si codigo numerico, usarlo tal cual
						if (isNaN(config_click_tecla) || config_click_tecla<1) config_click_tecla=sClickTecla.charCodeAt();
					}
				} else if (currentNode.localName=="avance") {
					if (currentNode.attributes.x!=null) config_avance_x=Number(currentNode.attributes.x);
					if (currentNode.attributes.y!=null) config_avance_y=Number(currentNode.attributes.y);
					if (currentNode.attributes.r!=null) config_avance_r=Number(currentNode.attributes.r);
					if (currentNode.attributes.dist!=null) config_avance_dist=Number(currentNode.attributes.dist);
					if (currentNode.attributes.tecla!=null) {
						var sAvanceTecla:String=String(currentNode.attributes.tecla);
						config_avance_tecla=Number(sAvanceTecla); // si codigo numerico, usarlo tal cual
						if (isNaN(config_avance_tecla) || config_avance_tecla<1) config_avance_tecla=sAvanceTecla.charCodeAt();
					}
				} else if (currentNode.localName=="retroceso") {
					if (currentNode.attributes.x!=null) config_retroceso_x=Number(currentNode.attributes.x);
					if (currentNode.attributes.y!=null) config_retroceso_y=Number(currentNode.attributes.y);
					if (currentNode.attributes.r!=null) config_retroceso_r=Number(currentNode.attributes.r);
					if (currentNode.attributes.dist!=null) config_retroceso_dist=Number(currentNode.attributes.dist);
					if (currentNode.attributes.tecla!=null) {
						var sRetrocesoTecla:String=String(currentNode.attributes.tecla);
						config_retroceso_tecla=Number(sRetrocesoTecla); // si codigo numerico, usarlo tal cual
						if (isNaN(config_retroceso_tecla) || config_retroceso_tecla<1) config_retroceso_tecla=sRetrocesoTecla.charCodeAt();
					}
				} else if (currentNode.localName=="server") {
					if (currentNode.attributes.port!=null) config_server_port=Number(currentNode.attributes.port);
					if (currentNode.attributes.ip!=null) config_server_ip=String(currentNode.attributes.ip);
				}
				currentNode=currentNode.nextSibling;
			}
			// fin de la carga
			if (config_server_ip!=null && !isNaN(config_server_port)) {
				trace("connecting to server "+config_server_ip+" ("+config_server_port+")");
				conexion=new Socket();
				conexion.addEventListener(IOErrorEvent.IO_ERROR,socketError);
				conexion.addEventListener(SecurityErrorEvent.SECURITY_ERROR,socketError);
				conexion.connect(config_server_ip,config_server_port);				
			}
			
			// continuar carga de la aplicacion
			init();
		}
		
		public function socketError(e:Event) {
			trace("no connect");
		}
		
		public function init(e:Event=null) {
			stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
			stage.scaleMode = StageScaleMode.SHOW_ALL;
			stage.align=StageAlign.TOP;

			//esconder cursor de raton natural
			Mouse.hide();
			
			// TUIO
			this.tc = new TuioClient(new LCConnector());
			//this.tc = new TuioClient(new UDPConnector()); // UDP en AIR?
			
			this.tmanager = TuioManager.init(stage,tc);
			this.tmanager.triggerTouchOnBlob = true;
			//GestureManager.init(stage,tc);
			//GestureManager.addGesture(new RotateGesture());
			
			TuioManager.getInstance().doubleTapTimeout=500;
			TuioManager.getInstance().doubleTapDistance=100;
			TuioManager.getInstance().holdTimeout=1000;
			//this.tmanager.dispatchNativeTouchEvents=true;
			if (DEBUG) this.tc.addListener(TuioDebug.init(stage));		// solo para DEBUG
			if (MOUSE && DEBUG) {
				var winTouch:MouseToTouchDispatcher = new MouseToTouchDispatcher(stage);
			}
			
			stage.addEventListener(TouchEvent.TOUCH_DOWN, pulsar);
			//stage.addEventListener(TouchEvent.TOUCH_OUT, soltar);
			stage.addEventListener(TouchEvent.TOUCH_MOVE, mover);
			if (MOUSE) stage.addEventListener(MouseEvent.MOUSE_MOVE, moverRaton);
			stage.addEventListener(TouchEvent.TOUCH_UP, soltar);
			//stage.addEventListener(TouchEvent.DOUBLE_TAP, doubletap);
			
			// parada suave
			addEventListener(Event.ENTER_FRAME, suave);
			
			// cargar animacion de click... como externo
			loader.contentLoaderInfo.addEventListener(Event.COMPLETE, insertMovie);
			loader.load(new URLRequest("click.swf"));
			
			stage.addEventListener(KeyboardEvent.KEY_DOWN, tecla);
		}
		
		public function tecla(e:KeyboardEvent=null) {
			trace(":::: "+e.keyCode);
		}
		
		function insertMovie(evt:Event):void{ 
			click=(loader.content as MovieClip).getChildAt(0) as MovieClip;
			addChild(click);
			click.x=click_dummy.x;
			click.y=click_dummy.y;
			setChildIndex(click,getChildIndex(click_dummy));
			removeChild(click_dummy);
		}
		
 
		
		// eventos de touch
		public function pulsar(e:TouchEvent) {
			trace("pulsar");
			listTouchs.push(e.tuioContainer);
			showListTouchs(e);
			if (isNaN(touchId)) {
				// comprobar taps en botones
					tap(e);
				// comenzar a arrastrar
					touchId=e.tuioContainer.sessionID;
					oldX=e.stageX/stage.stageWidth;  // coord 0..1
					oldY=e.stageY/stage.stageHeight; // coord 0..1
					oldR=boton.rotation;
			}
		}
		public function soltar(e:TouchEvent) {
			trace("soltar");
			listTouchs.splice(listTouchs.indexOf(e.tuioContainer),1)
			showListTouchs();
			if (!isNaN(touchId)) {
				if (touchId==e.tuioContainer.sessionID) { //solo si se suelta el mismo
					//calcular distancia de arrastre
					var distX:Number=((e.stageX/stage.stageWidth)-oldX); // en coord 0..1
					//var distY:Number=(oldY-e.stageY);
					//var dist:Number=Math.sqrt((distX*distX)+(distY*distY));
					touchId=NaN;
					if (distX>0 && Math.abs(distX)>config_avance_dist) lanzarArrastre(distX);
					if (distX<0 && Math.abs(distX)>config_retroceso_dist) lanzarArrastre(distX);
					//if (Math.abs(dist)>LIMITE) lanzarArrastre(dist);
					// parada suave
					botonInercia=(e.tuioContainer.m)*((distX>0)?1:-1);
				}
			}
		}
		public function mover(e:TouchEvent) {
			showListTouchs(e);
			if (!isNaN(touchId)) {
				if (touchId==e.tuioContainer.sessionID) { // solo cuando mueve el inicial
					// calcular distancia de arrastre actual
					var distX:Number=(oldX-(e.stageX/stage.stageWidth)); // la x nos da el agulo
					distX=distX*360; // pasar a 0..360 (grados)
					boton.rotation=oldR+distX;
				}
			}
		}
		
		public function showListTouchs(moved:TouchEvent=null) {
			num.text=(listTouchs.length).toString()+"\n-----\n";
			if (moved!=null) num.appendText(moved.stageX/stage.stageWidth+"\n"+moved.stageY/stage.stageHeight+"\n-----\n");
			for (var i:int=0;i<listTouchs.length;i++) {
				num.appendText((listTouchs[i] as TuioContainer).sessionID.toString());
				if (moved!=null && listTouchs[i]==moved.tuioContainer) num.appendText("m");
				num.appendText("\n");
			}
		}
		
		// simular Touch_move con el raton
		public function moverRaton(e:MouseEvent=null) {
			if (!isNaN(touchId)) {
				var tc:TuioContainer=new TuioContainer("blob",touchId,0,0,0,0,0,0,10,0);
				var te:TouchEvent=new TouchEvent(TouchEvent.TOUCH_MOVE,true,false,e.localX,e.localY,e.stageX,e.stageY,null,tc);
				mover(te);
			}
		}
		
		public function suave(e:Event=null) {
			if (botonInercia!=0) {
				boton.rotation-=botonInercia;
				botonInercia*=0.8;
				if (Math.abs(botonInercia)<0.2) botonInercia=0; // detener si tiene poca velocidad
			}
		}
		
		public function tap(e:TouchEvent) {
			var distX:Number=(e.stageX/stage.stageWidth); // pasar a 0..1
			var distY:Number=(e.stageY/stage.stageHeight); // pasar a 0..1
			var dist:Number=0;
			// check Click
			dist=getDistance(distX,distY,config_click_x,config_click_y);
			if (dist<config_click_r) lanzarClick(); // lanzar click
			// check Avanzar
			dist=getDistance(distX,distY,config_avance_x,config_avance_y);
			if (dist<config_avance_r) {
				lanzarArrastre(1); // lanzar click
				botonInercia=10;
			}
			// check Retroceder
			dist=getDistance(distX,distY,config_retroceso_x,config_retroceso_y);
			if (dist<config_retroceso_r) {
				lanzarArrastre(-1); // lanzar click
				botonInercia=-10;
			}
		}
		
		public function getDistance(origX,origY,destX,destY):Number {
			var distX:Number=Math.abs(origX-destX); // distancia x al boton
			var distY:Number=Math.abs(origY-destY); // distancia y al boton
			if (distX>0.5) distX=1-distX;
			if (distY>0.5) distY=1-distY;
			var dist:Number=Math.sqrt(distX*distX+distY*distY);
			return dist;
		}
		
		public function doubletap(e:TouchEvent) {
			// da igual donde, lanzar clic
			trace("DOBLE_TAP !!!!!!!!!!!!! ");
				lanzarClick();
		}
		
		public function lanzarClick() {
			// lanza la animacion (feedback)
			trace("tap");
			click.gotoAndPlay(2);
			if (conexion.connected) {
				conexion.writeByte(config_click_tecla);
				conexion.flush();
			}
		}
		
		public function lanzarArrastre(dist:Number=0) {
			if (dist>0) { // avance
				trace("avance: >>>>>      "+dist+"("+config_avance_tecla+")");
				if (conexion.connected) {
					conexion.writeByte(config_avance_tecla);
					conexion.flush();
				}
			} else if (dist<0) { // retroceso
				trace("retroceso: >>>>>      "+dist+"("+config_retroceso_tecla+")");
				if (conexion.connected) {
					conexion.writeByte(config_retroceso_tecla);
					conexion.flush();
				}
			}
		}
		
		
	}
	
}
