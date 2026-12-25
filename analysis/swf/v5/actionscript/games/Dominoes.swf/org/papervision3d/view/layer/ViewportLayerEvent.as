package org.papervision3d.view.layer
{
   import flash.events.Event;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class ViewportLayerEvent extends Event
   {
      
      public static const CHILD_ADDED:String = "childAdded";
      
      public static const CHILD_REMOVED:String = "childRemoved";
      
      public var layer:ViewportLayer;
      
      public var do3d:DisplayObject3D;
      
      public function ViewportLayerEvent(type:String, do3d:DisplayObject3D = null, layer:ViewportLayer = null)
      {
         super(type,false,false);
         this.do3d = do3d;
         this.layer = layer;
      }
   }
}

