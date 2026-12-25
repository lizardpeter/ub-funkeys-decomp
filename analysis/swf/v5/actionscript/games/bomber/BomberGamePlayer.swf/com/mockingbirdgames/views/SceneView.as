package com.mockingbirdgames.views
{
   import com.mockingbirdgames.document.SceneDocument;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import mx.events.PropertyChangeEvent;
   
   public class SceneView extends Sprite
   {
      
      private var _layers:Sprite = new Sprite();
      
      private var _sceneDocument:SceneDocument;
      
      private var _backgroundColor:uint = 0;
      
      public function SceneView()
      {
         super();
         addChild(layers);
      }
      
      override public function get width() : Number
      {
         if(sceneDocument)
         {
            return sceneDocument.width;
         }
         return super.width;
      }
      
      override public function get height() : Number
      {
         if(sceneDocument)
         {
            return sceneDocument.height;
         }
         return super.height;
      }
      
      public function get layers() : Sprite
      {
         return _layers;
      }
      
      public function set backgroundColor(param1:uint) : void
      {
         _backgroundColor = param1;
         drawBackground(width,height,_backgroundColor);
      }
      
      private function handleScenePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "id")
         {
            name = "sceneView" + sceneDocument.id;
         }
         else if(param1.property == "width")
         {
            width = sceneDocument.width;
         }
         else if(param1.property == "height")
         {
            height = sceneDocument.height;
         }
         else if(param1.property == "backgroundColor")
         {
            backgroundColor = sceneDocument.backgroundColor;
         }
      }
      
      override public function set height(param1:Number) : void
      {
         resizeScene(width,param1);
      }
      
      private function refreshViewFromScene() : void
      {
         if(sceneDocument)
         {
            name = "sceneView" + sceneDocument.id;
            width = sceneDocument.width;
            height = sceneDocument.height;
            backgroundColor = sceneDocument.backgroundColor;
         }
      }
      
      private function drawBackground(param1:Number, param2:Number, param3:uint) : void
      {
         graphics.clear();
         graphics.beginFill(param3);
         graphics.drawRect(0,0,param1,param2);
         graphics.endFill();
      }
      
      public function get backgroundColor() : uint
      {
         return _backgroundColor;
      }
      
      private function resizeScene(param1:Number, param2:Number) : void
      {
         drawBackground(param1,param2,backgroundColor);
         scrollRect = new Rectangle(0,0,param1,param2);
      }
      
      override public function set width(param1:Number) : void
      {
         resizeScene(param1,height);
      }
      
      public function set sceneDocument(param1:SceneDocument) : void
      {
         if(_sceneDocument != param1)
         {
            if(_sceneDocument)
            {
               _sceneDocument.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleScenePropertyChange);
            }
            _sceneDocument = param1;
            if(_sceneDocument)
            {
               _sceneDocument.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleScenePropertyChange);
            }
            refreshViewFromScene();
         }
      }
      
      public function get sceneDocument() : SceneDocument
      {
         return _sceneDocument;
      }
   }
}

