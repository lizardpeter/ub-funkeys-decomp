package com.mockingbirdgames.views
{
   import com.mockingbirdgames.document.BackgroundResource;
   import com.mockingbirdgames.document.Layer;
   import com.mockingbirdgames.engine.SceneManager;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import mx.events.PropertyChangeEvent;
   
   public class LayerView extends Sprite
   {
      
      private var sceneManager:SceneManager;
      
      private var _tiles:Sprite = new Sprite();
      
      private var _instances:Sprite = new Sprite();
      
      private var _layer:Layer;
      
      private var _backgroundBitmap:BitmapData = null;
      
      private var _backgroundResource:BackgroundResource = null;
      
      public function LayerView(param1:SceneManager, param2:Layer = null)
      {
         super();
         this.sceneManager = param1;
         _layer = param2;
         addChild(tiles);
         addChild(instances);
         addEventListener(Event.ENTER_FRAME,handleEnterFrame,false,0,true);
         if(param2)
         {
            backgroundResource = param1.modelLocator.resourceLibrary.getBackgroundResourceById(param2.backgroundResourceId);
            param2.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleLayerPropertyChange,false,0,true);
         }
      }
      
      private function resizeLayer(param1:Number, param2:Number) : void
      {
         drawBackground(param1,param2,backgroundBitmap);
         scrollRect = new Rectangle(0,0,param1,param2);
      }
      
      public function get tiles() : Sprite
      {
         return _tiles;
      }
      
      private function get parentSceneView() : SceneView
      {
         var _loc1_:Object = this.parent;
         while(Boolean(_loc1_) && !(_loc1_ is SceneView))
         {
            _loc1_ = _loc1_.parent;
         }
         return _loc1_ as SceneView;
      }
      
      public function get instances() : Sprite
      {
         return _instances;
      }
      
      public function get layer() : Layer
      {
         return _layer;
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         var _loc2_:SceneView = parentSceneView;
         if(Boolean(_loc2_) && (_loc2_.width != width || _loc2_.height != height))
         {
            resizeLayer(_loc2_.width,_loc2_.height);
         }
      }
      
      private function drawBackground(param1:Number, param2:Number, param3:BitmapData) : void
      {
         var _loc4_:Matrix = null;
         graphics.clear();
         if(param3)
         {
            _loc4_ = new Matrix();
            _loc4_.createBox(1,1,0,0,param2 - param3.height);
            graphics.beginBitmapFill(param3,_loc4_);
         }
         else
         {
            graphics.beginFill(0,0);
         }
         graphics.drawRect(0,0,param1,param2);
         graphics.endFill();
      }
      
      public function get id() : String
      {
         return layer ? layer.id : "";
      }
      
      private function handleLayerPropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "backgroundResourceId")
         {
            backgroundResource = sceneManager.modelLocator.resourceLibrary.getBackgroundResourceById(layer.backgroundResourceId);
         }
      }
      
      public function get backgroundResource() : BackgroundResource
      {
         return _backgroundResource;
      }
      
      private function handleBackgroundResourceChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "bitmapData")
         {
            backgroundBitmap = backgroundResource.bitmapData;
         }
      }
      
      public function set backgroundBitmap(param1:BitmapData) : void
      {
         _backgroundBitmap = param1;
         drawBackground(width,height,_backgroundBitmap);
      }
      
      public function get backgroundBitmap() : BitmapData
      {
         return _backgroundBitmap;
      }
      
      public function set backgroundResource(param1:BackgroundResource) : void
      {
         if(param1 != _backgroundResource)
         {
            if(_backgroundResource)
            {
               _backgroundResource.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleBackgroundResourceChange);
            }
            _backgroundResource = param1;
            if(_backgroundResource)
            {
               _backgroundResource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleBackgroundResourceChange,false,0,true);
            }
            if(_backgroundResource)
            {
               backgroundBitmap = backgroundResource.bitmapData;
            }
         }
      }
   }
}

