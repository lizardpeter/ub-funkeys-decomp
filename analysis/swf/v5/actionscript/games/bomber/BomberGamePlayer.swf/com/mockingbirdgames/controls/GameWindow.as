package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.GameDocument;
   import com.mockingbirdgames.document.ObjectInstance;
   import com.mockingbirdgames.document.SceneDocument;
   import com.mockingbirdgames.engine.GameEngine;
   import com.mockingbirdgames.events.GameWindowEvent;
   import com.mockingbirdgames.views.GameView;
   import com.mockingbirdgames.views.InstanceView;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import mx.core.UIComponent;
   import mx.events.DragEvent;
   import mx.events.PropertyChangeEvent;
   
   public class GameWindow extends UIComponent
   {
      
      [Bindable("gameScaleChanged")]
      private var _gameScaleY:Number = 1;
      
      private var draggingInstance:ObjectInstance;
      
      private var _50398263dragInstancesEnabled:Boolean = true;
      
      private var _800052016panningEnabled:Boolean = true;
      
      private var panningView:Boolean = false;
      
      private var lastPanY:Number = 0;
      
      private var lastPanX:Number = 0;
      
      private var selectedObjectInstanceView:InstanceView;
      
      private var draggingInstanceView:InstanceView;
      
      private var _1469326694repeatClicks:Boolean = false;
      
      private var _gameEngine:GameEngine;
      
      private var dragPanning:Boolean = false;
      
      private var _gameScaleX:Number = 1;
      
      public function GameWindow()
      {
         super();
         GameView.hudFont = "Kid Kosmic";
         GameView.messageFont = "Kid Kosmic";
         _gameEngine = new GameEngine();
         gameEngine.gameView.mouseChildren = false;
         addEventListener(MouseEvent.CLICK,handleMouseClick);
         addEventListener(MouseEvent.MOUSE_DOWN,handleMouseDown);
         addEventListener(MouseEvent.MOUSE_MOVE,handleMouseMove);
         addEventListener(MouseEvent.MOUSE_UP,handleMouseUp);
         addEventListener(MouseEvent.ROLL_OVER,handleRollOver);
         addEventListener(MouseEvent.ROLL_OUT,handleRollOut);
         addEventListener(DragEvent.DRAG_OVER,handleDragOver);
         addEventListener(DragEvent.DRAG_EXIT,handleDragExit);
         addEventListener(DragEvent.DRAG_DROP,handleDragDrop);
      }
      
      private function set _3165170game(param1:GameDocument) : void
      {
         gameEngine.gameDocument = param1;
         if(Boolean(gameEngine.gameDocument) && Boolean(gameEngine.gameDocument.scenes.length))
         {
            gameEngine.activeSceneDocument = gameEngine.gameDocument.scenes.getItemAt(0) as SceneDocument;
         }
         invalidateDisplayList();
      }
      
      private function handleDragDrop(param1:DragEvent) : void
      {
         handleDragExit(param1);
      }
      
      public function focusOnPlayer() : void
      {
         var _loc1_:ObjectInstance = null;
         if(gameEngine.viewZoom != 1)
         {
            return;
         }
         if(gameEngine.activeSceneDocument)
         {
            for each(_loc1_ in gameEngine.activeSceneDocument.instances)
            {
               if(_loc1_.playerFocus)
               {
                  gameEngine.activeSceneDocument.viewInstanceId = _loc1_.id;
                  break;
               }
            }
         }
         gameEngine.followViewInstance = true;
         gameEngine.updateCamera();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         addChild(gameEngine.gameView);
      }
      
      private function handleMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:InstanceView = null;
         if(!panningEnabled && !dragInstancesEnabled)
         {
            addEventListener(Event.ENTER_FRAME,handleEnterFrame,false,0,true);
            return;
         }
         lastPanX = param1.stageX;
         lastPanY = param1.stageY;
         if(dragInstancesEnabled)
         {
            _loc2_ = new Point(param1.stageX,param1.stageY);
            _loc3_ = getInstanceViewAtPoint(_loc2_);
            if(_loc3_)
            {
               draggingInstance = _loc3_.objectInstance;
               draggingInstanceView = _loc3_;
            }
            else
            {
               draggingInstance = null;
            }
         }
         gameEngine.followViewInstance = false;
         panningView = true;
         addEventListener(Event.ENTER_FRAME,doAutoPan);
      }
      
      private function handleMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:Point = new Point(param1.stageX,param1.stageY);
         var _loc3_:InstanceView = getInstanceViewAtPoint(_loc2_);
         if(Boolean(_loc3_) && Boolean(_loc3_.objectInstance))
         {
            dispatchEvent(new GameWindowEvent(GameWindowEvent.OBJECT_INSTANCE_CLICKED,_loc3_.objectInstance,_loc3_));
         }
      }
      
      private function getInstanceViewAtPoint(param1:Point) : InstanceView
      {
         var _loc2_:Array = getAllDisplayObjectsUnderPoint(param1);
         var _loc3_:InstanceView = null;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_] as InstanceView;
            if(_loc3_)
            {
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function get paused() : Boolean
      {
         return !gameEngine.sceneManager.isRunning;
      }
      
      [Bindable(event="propertyChange")]
      public function get panningEnabled() : Boolean
      {
         return this._800052016panningEnabled;
      }
      
      public function handleKeyboardEvent(param1:KeyboardEvent) : void
      {
         gameEngine.sceneManager.handleKeyboardEvent(param1);
      }
      
      private function getAllDisplayObjectsUnderPoint(param1:Point) : Array
      {
         var _loc4_:Object = null;
         var _loc2_:Array = stage.getObjectsUnderPoint(param1);
         var _loc3_:Array = [];
         while(_loc2_.length > 0)
         {
            _loc4_ = _loc2_.pop();
            if(_loc4_)
            {
               _loc3_.push(_loc4_);
               if(DisplayObject(_loc3_[_loc3_.length - 1]).parent != DisplayObject(_loc2_[_loc2_.length - 1]))
               {
                  _loc2_.push(DisplayObject(_loc3_[_loc3_.length - 1]).parent);
               }
            }
         }
         return _loc3_;
      }
      
      [Bindable(event="propertyChange")]
      public function get dragInstancesEnabled() : Boolean
      {
         return this._50398263dragInstancesEnabled;
      }
      
      private function handleRollOver(param1:MouseEvent) : void
      {
      }
      
      private function handleDragExit(param1:DragEvent) : void
      {
         if(dragPanning)
         {
            removeEventListener(Event.ENTER_FRAME,doAutoPan);
            dragPanning = false;
            panningView = false;
         }
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         if(!repeatClicks)
         {
            return;
         }
         var _loc2_:Point = new Point(mouseX,mouseY);
         _loc2_ = localToGlobal(_loc2_);
         var _loc3_:InstanceView = getInstanceViewAtPoint(_loc2_);
         if(Boolean(_loc3_) && Boolean(_loc3_.objectInstance))
         {
            dispatchEvent(new GameWindowEvent(GameWindowEvent.OBJECT_INSTANCE_CLICKED,_loc3_.objectInstance,_loc3_));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set goalsEnabled(param1:Boolean) : void
      {
         var _loc2_:Object = this.goalsEnabled;
         if(_loc2_ !== param1)
         {
            this._1908737889goalsEnabled = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goalsEnabled",_loc2_,param1));
         }
      }
      
      private function handleRollOut(param1:MouseEvent) : void
      {
      }
      
      private function set _995321554paused(param1:Boolean) : void
      {
         if(param1)
         {
            gameEngine.sceneManager.stopScene();
         }
         else
         {
            gameEngine.sceneManager.startScene();
         }
      }
      
      private function handleMouseMove(param1:MouseEvent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Point = null;
         if(!param1.buttonDown || dragPanning)
         {
            return;
         }
         if(panningEnabled || Boolean(draggingInstance))
         {
            _loc2_ = lastPanX - param1.stageX;
            _loc3_ = lastPanY - param1.stageY;
            _loc2_ /= gameEngine.gameView.scaleX * gameEngine.viewZoom;
            _loc3_ /= gameEngine.gameView.scaleY * gameEngine.viewZoom;
            if(draggingInstance)
            {
               draggingInstance.x = draggingInstanceView.x;
               draggingInstance.y = draggingInstanceView.y;
               draggingInstance.x -= _loc2_;
               draggingInstance.y -= _loc3_;
            }
            else if(panningView)
            {
               _loc4_ = gameEngine.viewCenterPoint.clone();
               _loc4_.offset(_loc2_,_loc3_);
               gameEngine.viewCenterPoint = _loc4_;
            }
            lastPanX = param1.stageX;
            lastPanY = param1.stageY;
         }
      }
      
      public function reset() : void
      {
         gameEngine.resetScene();
         focusOnPlayer();
      }
      
      public function grabScreenshot(param1:Number = 1) : BitmapData
      {
         gameEngine.gameView.showMessages = false;
         var _loc2_:Number = game.width * param1;
         var _loc3_:Number = game.height * param1;
         var _loc4_:BitmapData = new BitmapData(_loc2_,_loc3_,false,0);
         var _loc5_:Matrix = new Matrix();
         _loc5_.scale(_loc2_ / game.width,_loc3_ / game.height);
         _loc4_.draw(gameEngine.gameView,_loc5_,null,null,null,true);
         gameEngine.gameView.showMessages = true;
         return _loc4_;
      }
      
      public function set repeatClicks(param1:Boolean) : void
      {
         var _loc2_:Object = this._1469326694repeatClicks;
         if(_loc2_ !== param1)
         {
            this._1469326694repeatClicks = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"repeatClicks",_loc2_,param1));
         }
      }
      
      public function get gameEngine() : GameEngine
      {
         return _gameEngine;
      }
      
      private function handleMouseUp(param1:MouseEvent) : void
      {
         panningView = false;
         draggingInstance = null;
         removeEventListener(Event.ENTER_FRAME,handleEnterFrame);
         removeEventListener(Event.ENTER_FRAME,doAutoPan);
      }
      
      private function set _1908737889goalsEnabled(param1:Boolean) : void
      {
         gameEngine.sceneManager.goalsEnabled = param1;
      }
      
      [Bindable("gameScaleChanged")]
      public function get gameScaleX() : Number
      {
         return _gameScaleX;
      }
      
      public function get gameScaleY() : Number
      {
         return _gameScaleY;
      }
      
      private function doAutoPan(param1:Event) : void
      {
         var _loc5_:Point = null;
         var _loc2_:Number = 32;
         var _loc3_:Number = 8;
         var _loc4_:Point = new Point(0,0);
         if(mouseX < _loc2_)
         {
            _loc4_.x = -_loc3_;
         }
         else if(mouseX > unscaledWidth - _loc2_)
         {
            _loc4_.x = _loc3_;
         }
         if(mouseY < _loc2_)
         {
            _loc4_.y = -_loc3_;
         }
         else if(mouseY > unscaledHeight - _loc2_)
         {
            _loc4_.y = _loc3_;
         }
         if(_loc4_.length != 0)
         {
            _loc5_ = gameEngine.viewCenterPoint.clone();
            _loc5_ = _loc5_.add(_loc4_);
            gameEngine.viewCenterPoint = _loc5_.clone();
            _loc5_ = gameEngine.viewCenterPoint.subtract(_loc5_);
            if(_loc5_.x != 0)
            {
               _loc4_.x = 0;
            }
            if(_loc5_.y != 0)
            {
               _loc4_.y = 0;
            }
            if(draggingInstance)
            {
               draggingInstance.x = draggingInstanceView.x;
               draggingInstance.y = draggingInstanceView.y;
               draggingInstance.x += _loc4_.x;
               draggingInstance.y += _loc4_.y;
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set game(param1:GameDocument) : void
      {
         var _loc2_:Object = this.game;
         if(_loc2_ !== param1)
         {
            this._3165170game = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"game",_loc2_,param1));
         }
      }
      
      public function set panningEnabled(param1:Boolean) : void
      {
         var _loc2_:Object = this._800052016panningEnabled;
         if(_loc2_ !== param1)
         {
            this._800052016panningEnabled = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"panningEnabled",_loc2_,param1));
         }
      }
      
      public function get goalsEnabled() : Boolean
      {
         return gameEngine.sceneManager.goalsEnabled;
      }
      
      [Bindable(event="propertyChange")]
      public function set paused(param1:Boolean) : void
      {
         var _loc2_:Object = this.paused;
         if(_loc2_ !== param1)
         {
            this._995321554paused = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"paused",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get repeatClicks() : Boolean
      {
         return this._1469326694repeatClicks;
      }
      
      public function set dragInstancesEnabled(param1:Boolean) : void
      {
         var _loc2_:Object = this._50398263dragInstancesEnabled;
         if(_loc2_ !== param1)
         {
            this._50398263dragInstancesEnabled = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dragInstancesEnabled",_loc2_,param1));
         }
      }
      
      private function handleDragOver(param1:DragEvent) : void
      {
         if(!dragPanning)
         {
            addEventListener(Event.ENTER_FRAME,doAutoPan);
            gameEngine.followViewInstance = false;
            panningView = true;
            dragPanning = true;
         }
      }
      
      public function get game() : GameDocument
      {
         return gameEngine.gameDocument;
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc6_:Shape = null;
         super.updateDisplayList(param1,param2);
         if(!gameEngine || !gameEngine.gameDocument)
         {
            return;
         }
         var _loc3_:int = gameEngine.gameDocument.width;
         var _loc4_:int = gameEngine.gameDocument.height;
         gameEngine.gameView.scaleX = _gameScaleX = param1 / _loc3_;
         gameEngine.gameView.scaleY = _gameScaleY = param2 / _loc4_;
         dispatchEvent(new Event("gameScaleChanged"));
         var _loc5_:Number = Number(getStyle("cornerRadius"));
         if(isNaN(_loc5_))
         {
            _loc5_ = 0;
         }
         if(mask)
         {
            removeChild(mask);
         }
         mask = null;
         if(_loc5_)
         {
            _loc6_ = new Shape();
            _loc6_.graphics.beginFill(16777215);
            _loc6_.graphics.drawRoundRect(0,0,param1,param2,_loc5_ * 2,_loc5_ * 2);
            _loc6_.graphics.endFill();
            _loc6_.visible = false;
            addChild(_loc6_);
            mask = _loc6_;
         }
      }
   }
}

