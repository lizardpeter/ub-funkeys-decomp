package org.papervision3d.core.render.command
{
   import flash.display.Sprite;
   import flash.events.Event;
   import org.papervision3d.view.Viewport3D;
   
   public class VectorShapeHitTest extends Sprite
   {
      
      private static var _instance:VectorShapeHitTest;
      
      private var viewport:Viewport3D;
      
      public function VectorShapeHitTest()
      {
         super();
      }
      
      public static function get instance() : VectorShapeHitTest
      {
         if(_instance == null)
         {
            _instance = new VectorShapeHitTest();
         }
         _instance.alpha = 0;
         _instance.mouseEnabled = false;
         return _instance;
      }
      
      private function onStageResized(event:Event) : void
      {
         _instance.x = viewport.containerSprite.x;
         _instance.y = viewport.containerSprite.y;
      }
      
      override public function hitTestPoint(x:Number, y:Number, shapeFlag:Boolean = false) : Boolean
      {
         if(viewport)
         {
            return super.hitTestPoint(x + viewport.containerSprite.x,y + viewport.containerSprite.y,shapeFlag);
         }
         return super.hitTestPoint(x,y,false);
      }
      
      public function assignViewport(viewport:Viewport3D) : void
      {
         instance.viewport = viewport;
         instance.x = viewport.containerSprite.x;
         instance.y = viewport.containerSprite.y;
         viewport.addChild(_instance);
         try
         {
            viewport.stage.addEventListener(Event.RESIZE,onStageResized);
         }
         catch(e:Error)
         {
         }
      }
   }
}

