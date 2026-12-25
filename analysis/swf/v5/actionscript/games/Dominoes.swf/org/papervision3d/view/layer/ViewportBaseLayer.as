package org.papervision3d.view.layer
{
   import org.papervision3d.objects.DisplayObject3D;
   import org.papervision3d.view.Viewport3D;
   
   public class ViewportBaseLayer extends ViewportLayer
   {
      
      public function ViewportBaseLayer(viewport:Viewport3D)
      {
         super(viewport,null);
      }
      
      override public function getChildLayer(do3d:DisplayObject3D, createNew:Boolean = true, recurse:Boolean = false) : ViewportLayer
      {
         if(layers[do3d])
         {
            return layers[do3d];
         }
         if(createNew || do3d.useOwnContainer)
         {
            return getChildLayerFor(do3d,recurse);
         }
         return this;
      }
      
      override public function updateBeforeRender() : void
      {
         clear();
         for(var i:* = int(childLayers.length - 1); i >= 0; i--)
         {
            if(childLayers[i].dynamicLayer)
            {
               removeLayerAt(i);
            }
         }
         super.updateBeforeRender();
      }
   }
}

