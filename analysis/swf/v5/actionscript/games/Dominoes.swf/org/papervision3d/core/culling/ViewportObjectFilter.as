package org.papervision3d.core.culling
{
   import flash.utils.Dictionary;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class ViewportObjectFilter implements IObjectCuller
   {
      
      protected var _mode:int;
      
      protected var objects:Dictionary;
      
      public function ViewportObjectFilter(mode:int)
      {
         super();
         this.mode = mode;
         init();
      }
      
      public function addObject(do3d:DisplayObject3D) : void
      {
         objects[do3d] = do3d;
      }
      
      public function get mode() : int
      {
         return _mode;
      }
      
      public function set mode(mode:int) : void
      {
         _mode = mode;
      }
      
      public function removeObject(do3d:DisplayObject3D) : void
      {
         delete objects[do3d];
      }
      
      private function init() : void
      {
         objects = new Dictionary(true);
      }
      
      public function testObject(object:DisplayObject3D) : int
      {
         if(objects[object])
         {
            return 1 - _mode;
         }
         return mode;
      }
      
      public function destroy() : void
      {
         objects = null;
      }
   }
}

