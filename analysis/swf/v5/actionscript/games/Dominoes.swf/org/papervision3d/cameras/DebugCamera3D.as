package org.papervision3d.cameras
{
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import org.papervision3d.view.Viewport3D;
   
   public class DebugCamera3D extends Camera3D
   {
      
      protected var keyLeft:Boolean = false;
      
      protected var targetRotationX:Number = 0;
      
      protected var targetRotationY:Number = 0;
      
      protected var sideFactor:Number = 0;
      
      protected var _propertiesDisplay:Sprite;
      
      protected var viewport3D:Viewport3D;
      
      protected var fovText:TextField;
      
      protected var xText:TextField;
      
      protected var yText:TextField;
      
      protected var zText:TextField;
      
      protected var startPoint:Point;
      
      protected var startRotationX:Number;
      
      protected var startRotationY:Number;
      
      protected var keyBackward:Boolean = false;
      
      protected var farText:TextField;
      
      protected var keyForward:Boolean = false;
      
      protected var rotationXText:TextField;
      
      protected var rotationZText:TextField;
      
      protected var rotationYText:TextField;
      
      protected var forwardFactor:Number = 0;
      
      protected var nearText:TextField;
      
      protected var viewportStage:Stage;
      
      protected var _inertia:Number = 3;
      
      protected var keyRight:Boolean = false;
      
      public function DebugCamera3D(viewport3D:Viewport3D, fovY:Number = 90, near:Number = 10, far:Number = 5000)
      {
         super(fovY,near,far,true);
         this.viewport3D = viewport3D;
         this.viewport = viewport3D.sizeRectangle;
         this.focus = this.viewport.height / 2 / Math.tan(fovY / 2 * (Math.PI / 180));
         this.zoom = this.focus / near;
         this.focus = near;
         this.far = far;
         displayProperties();
         checkStageReady();
      }
      
      protected function keyDownHandler(event:KeyboardEvent) : void
      {
         switch(event.keyCode)
         {
            case "W".charCodeAt():
            case Keyboard.UP:
               keyForward = true;
               keyBackward = false;
               break;
            case "S".charCodeAt():
            case Keyboard.DOWN:
               keyBackward = true;
               keyForward = false;
               break;
            case "A".charCodeAt():
            case Keyboard.LEFT:
               keyLeft = true;
               keyRight = false;
               break;
            case "D".charCodeAt():
            case Keyboard.RIGHT:
               keyRight = true;
               keyLeft = false;
               break;
            case "Q".charCodeAt():
               var _loc3_:Number = rotationZ - 1;
               rotationZ = _loc3_;
               break;
            case "E".charCodeAt():
               _loc3_ = rotationZ + 1;
               rotationZ = _loc3_;
               break;
            case "F".charCodeAt():
               _loc3_ = fov - 1;
               fov = _loc3_;
               break;
            case "R".charCodeAt():
               _loc3_ = fov + 1;
               fov = _loc3_;
               break;
            case "G".charCodeAt():
               near -= 10;
               break;
            case "T".charCodeAt():
               near += 10;
               break;
            case "H".charCodeAt():
               far -= 10;
               break;
            case "Y".charCodeAt():
               far += 10;
         }
      }
      
      public function set inertia(inertia:Number) : void
      {
         _inertia = inertia;
      }
      
      protected function setupEvents() : void
      {
         viewportStage = viewport3D.containerSprite.stage;
         viewportStage.addEventListener(MouseEvent.MOUSE_DOWN,mouseDownHandler);
         viewportStage.addEventListener(MouseEvent.MOUSE_UP,mouseUpHandler);
         viewportStage.addEventListener(KeyboardEvent.KEY_DOWN,keyDownHandler);
         viewportStage.addEventListener(KeyboardEvent.KEY_UP,keyUpHandler);
         viewportStage.addEventListener(Event.ENTER_FRAME,onEnterFrameHandler);
      }
      
      protected function displayProperties() : void
      {
         _propertiesDisplay = new Sprite();
         _propertiesDisplay.graphics.beginFill(0);
         _propertiesDisplay.graphics.drawRect(0,0,100,100);
         _propertiesDisplay.graphics.endFill();
         _propertiesDisplay.x = 0;
         _propertiesDisplay.y = 0;
         var format:TextFormat = new TextFormat("_sans",9);
         xText = new TextField();
         yText = new TextField();
         zText = new TextField();
         rotationXText = new TextField();
         rotationYText = new TextField();
         rotationZText = new TextField();
         fovText = new TextField();
         nearText = new TextField();
         farText = new TextField();
         var textFields:Array = [xText,yText,zText,rotationXText,rotationYText,rotationZText,fovText,nearText,farText];
         var textFieldYSpacing:int = 10;
         for(var i:Number = 0; i < textFields.length; i++)
         {
            textFields[i].width = 100;
            textFields[i].selectable = false;
            textFields[i].textColor = 16776960;
            textFields[i].text = "";
            textFields[i].defaultTextFormat = format;
            textFields[i].y = textFieldYSpacing * i;
            _propertiesDisplay.addChild(textFields[i]);
         }
         viewport3D.addChild(_propertiesDisplay);
      }
      
      protected function onEnterFrameHandler(event:Event) : void
      {
         if(keyForward)
         {
            forwardFactor += 50;
         }
         if(keyBackward)
         {
            forwardFactor += -50;
         }
         if(keyLeft)
         {
            sideFactor += -50;
         }
         if(keyRight)
         {
            sideFactor += 50;
         }
         var rotationX:Number = this.rotationX + (targetRotationX - this.rotationX) / _inertia;
         var rotationY:Number = this.rotationY + (targetRotationY - this.rotationY) / _inertia;
         this.rotationX = Math.round(rotationX * 10) / 10;
         this.rotationY = Math.round(rotationY * 10) / 10;
         forwardFactor += (0 - forwardFactor) / _inertia;
         sideFactor += (0 - sideFactor) / _inertia;
         if(forwardFactor > 0)
         {
            this.moveForward(forwardFactor);
         }
         else
         {
            this.moveBackward(-forwardFactor);
         }
         if(sideFactor > 0)
         {
            this.moveRight(sideFactor);
         }
         else
         {
            this.moveLeft(-sideFactor);
         }
         xText.text = "x:" + int(x);
         yText.text = "y:" + int(y);
         zText.text = "z:" + int(z);
         rotationXText.text = "rotationX:" + int(rotationX);
         rotationYText.text = "rotationY:" + int(rotationY);
         rotationZText.text = "rotationZ:" + int(rotationZ);
         fovText.text = "fov:" + Math.round(fov);
         nearText.text = "near:" + Math.round(near);
         farText.text = "far:" + Math.round(far);
      }
      
      protected function mouseUpHandler(event:MouseEvent) : void
      {
         viewportStage.removeEventListener(MouseEvent.MOUSE_MOVE,mouseMoveHandler);
      }
      
      protected function keyUpHandler(event:KeyboardEvent) : void
      {
         switch(event.keyCode)
         {
            case "W".charCodeAt():
            case Keyboard.UP:
               keyForward = false;
               break;
            case "S".charCodeAt():
            case Keyboard.DOWN:
               keyBackward = false;
               break;
            case "A".charCodeAt():
            case Keyboard.LEFT:
               keyLeft = false;
               break;
            case "D".charCodeAt():
            case Keyboard.RIGHT:
               keyRight = false;
         }
      }
      
      public function get propsDisplay() : Sprite
      {
         return _propertiesDisplay;
      }
      
      public function get inertia() : Number
      {
         return _inertia;
      }
      
      protected function onAddedToStageHandler(event:Event) : void
      {
         setupEvents();
      }
      
      protected function mouseMoveHandler(event:MouseEvent) : void
      {
         targetRotationY = startRotationY - (startPoint.x - viewportStage.mouseX) / 2;
         targetRotationX = startRotationX + (startPoint.y - viewportStage.mouseY) / 2;
      }
      
      protected function mouseDownHandler(event:MouseEvent) : void
      {
         viewportStage.addEventListener(MouseEvent.MOUSE_MOVE,mouseMoveHandler);
         startPoint = new Point(viewportStage.mouseX,viewportStage.mouseY);
         startRotationY = this.rotationY;
         startRotationX = this.rotationX;
      }
      
      public function set propsDisplay(propsDisplay:Sprite) : void
      {
         _propertiesDisplay = propsDisplay;
      }
      
      private function checkStageReady() : void
      {
         if(viewport3D.containerSprite.stage == null)
         {
            viewport3D.containerSprite.addEventListener(Event.ADDED_TO_STAGE,onAddedToStageHandler);
         }
         else
         {
            setupEvents();
         }
      }
   }
}

