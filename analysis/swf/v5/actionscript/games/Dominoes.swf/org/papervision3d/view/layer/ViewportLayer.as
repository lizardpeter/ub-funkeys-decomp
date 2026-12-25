package org.papervision3d.view.layer
{
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.core.ns.pv3dview;
   import org.papervision3d.core.render.command.RenderableListItem;
   import org.papervision3d.objects.DisplayObject3D;
   import org.papervision3d.view.Viewport3D;
   import org.papervision3d.view.layer.util.ViewportLayerSortMode;
   
   use namespace pv3dview;
   
   public class ViewportLayer extends Sprite
   {
      
      public var layerIndex:Number;
      
      public var layers:Dictionary = new Dictionary(true);
      
      public var childLayers:Array;
      
      public var weight:Number = 0;
      
      public var dynamicLayer:Boolean = false;
      
      public var forceDepth:Boolean = false;
      
      public var displayObject3D:DisplayObject3D;
      
      public var sortMode:String = ViewportLayerSortMode.Z_SORT;
      
      protected var viewport:Viewport3D;
      
      public var displayObjects:Dictionary = new Dictionary(true);
      
      public var graphicsChannel:Graphics;
      
      public var originDepth:Number = 0;
      
      public var screenDepth:Number = 0;
      
      public function ViewportLayer(viewport:Viewport3D, do3d:DisplayObject3D, isDynamic:Boolean = false)
      {
         super();
         this.viewport = viewport;
         this.displayObject3D = do3d;
         this.dynamicLayer = isDynamic;
         this.graphicsChannel = this.graphics;
         if(isDynamic)
         {
            this.filters = do3d.filters;
            this.blendMode = do3d.blendMode;
            this.alpha = do3d.alpha;
         }
         if(do3d)
         {
            addDisplayObject3D(do3d);
            do3d.container = this;
         }
         init();
      }
      
      public function removeLayerAt(index:Number) : void
      {
         var do3d:DisplayObject3D = null;
         for each(do3d in childLayers[index].displayObjects)
         {
            unlinkChild(do3d);
         }
         removeChild(childLayers[index]);
         childLayers.splice(index,1);
      }
      
      private function onChildAdded(e:ViewportLayerEvent) : void
      {
         if(e.do3d)
         {
            linkChild(e.do3d,e.layer,e);
         }
      }
      
      public function addLayer(vpl:ViewportLayer) : void
      {
         var do3d:DisplayObject3D = null;
         var v:ViewportLayer = null;
         if(childLayers.indexOf(vpl) != -1)
         {
            PaperLogger.warning("Child layer already exists in ViewportLayer");
            return;
         }
         childLayers.push(vpl);
         addChild(vpl);
         vpl.addEventListener(ViewportLayerEvent.CHILD_ADDED,onChildAdded);
         vpl.addEventListener(ViewportLayerEvent.CHILD_REMOVED,onChildRemoved);
         for each(do3d in vpl.displayObjects)
         {
            linkChild(do3d,vpl);
         }
         for each(v in vpl.layers)
         {
            for each(do3d in v.displayObjects)
            {
               linkChild(do3d,v);
            }
         }
      }
      
      protected function getChildLayerFor(displayObject3D:DisplayObject3D, recurse:Boolean = false) : ViewportLayer
      {
         var vpl:ViewportLayer = null;
         if(displayObject3D)
         {
            vpl = new ViewportLayer(viewport,displayObject3D,displayObject3D.useOwnContainer);
            addLayer(vpl);
            if(recurse)
            {
               displayObject3D.addChildrenToLayer(displayObject3D,vpl);
            }
            return vpl;
         }
         PaperLogger.warning("Needs to be a do3d");
         return null;
      }
      
      public function updateAfterRender() : void
      {
         var vpl:ViewportLayer = null;
         for each(vpl in childLayers)
         {
            vpl.updateAfterRender();
         }
      }
      
      protected function init() : void
      {
         childLayers = new Array();
      }
      
      public function clear() : void
      {
         graphicsChannel.clear();
         reset();
      }
      
      public function childLayerIndex(do3d:DisplayObject3D) : Number
      {
         do3d = do3d.parentContainer ? do3d.parentContainer : do3d;
         for(var i:int = 0; i < childLayers.length; i++)
         {
            if(childLayers[i].hasDisplayObject3D(do3d))
            {
               return i;
            }
         }
         return -1;
      }
      
      protected function reset() : void
      {
         if(!forceDepth)
         {
            screenDepth = 0;
            originDepth = 0;
         }
         this.weight = 0;
      }
      
      public function updateInfo() : void
      {
         var vpl:ViewportLayer = null;
         for each(vpl in childLayers)
         {
            vpl.updateInfo();
            if(!forceDepth)
            {
               if(!isNaN(vpl.screenDepth))
               {
                  this.weight += vpl.weight;
                  this.screenDepth += vpl.screenDepth * vpl.weight;
                  this.originDepth += vpl.originDepth * vpl.weight;
               }
            }
         }
         if(!forceDepth)
         {
            this.screenDepth /= this.weight;
            this.originDepth /= this.weight;
         }
      }
      
      public function getChildLayer(do3d:DisplayObject3D, createNew:Boolean = true, recurse:Boolean = false) : ViewportLayer
      {
         do3d = do3d.parentContainer ? do3d.parentContainer : do3d;
         if(layers[do3d])
         {
            return layers[do3d];
         }
         if(createNew)
         {
            return getChildLayerFor(do3d,recurse);
         }
         return null;
      }
      
      protected function orderLayers() : void
      {
         var layer:ViewportLayer = null;
         for(var i:int = 0; i < childLayers.length; i++)
         {
            layer = childLayers[i];
            if(this.getChildIndex(layer) != i)
            {
               this.setChildIndex(layer,i);
            }
            layer.sortChildLayers();
         }
      }
      
      public function updateBeforeRender() : void
      {
         var vpl:ViewportLayer = null;
         clear();
         for each(vpl in childLayers)
         {
            vpl.updateBeforeRender();
         }
      }
      
      public function hasDisplayObject3D(do3d:DisplayObject3D) : Boolean
      {
         return displayObjects[do3d] != null;
      }
      
      public function sortChildLayers() : void
      {
         switch(sortMode)
         {
            case ViewportLayerSortMode.Z_SORT:
               childLayers.sortOn("screenDepth",Array.DESCENDING | Array.NUMERIC);
               break;
            case ViewportLayerSortMode.INDEX_SORT:
               childLayers.sortOn("layerIndex",Array.NUMERIC);
               break;
            case ViewportLayerSortMode.ORIGIN_SORT:
               childLayers.sortOn(["originDepth","screenDepth"],[Array.DESCENDING | Array.NUMERIC,Array.DESCENDING | Array.NUMERIC]);
         }
         orderLayers();
      }
      
      private function onChildRemoved(e:ViewportLayerEvent) : void
      {
         if(e.do3d)
         {
            unlinkChild(e.do3d,e);
         }
      }
      
      public function removeAllLayers() : void
      {
         for(var i:* = int(childLayers.length - 1); i >= 0; i--)
         {
            removeLayerAt(i);
         }
      }
      
      public function processRenderItem(rc:RenderableListItem) : void
      {
         if(!forceDepth)
         {
            if(!isNaN(rc.screenZ))
            {
               this.screenDepth += rc.screenZ;
               if(rc.instance)
               {
                  this.originDepth += rc.instance.world.n34;
                  this.originDepth += rc.instance.screen.z;
               }
               ++this.weight;
            }
         }
      }
      
      public function removeLayer(vpl:ViewportLayer) : void
      {
         var index:int = getChildIndex(vpl);
         if(index > -1)
         {
            removeLayerAt(index);
         }
         else
         {
            PaperLogger.error("Layer not found for removal.");
         }
      }
      
      private function linkChild(do3d:DisplayObject3D, vpl:ViewportLayer, e:ViewportLayerEvent = null) : void
      {
         layers[do3d] = vpl;
         dispatchEvent(new ViewportLayerEvent(ViewportLayerEvent.CHILD_ADDED,do3d,vpl));
      }
      
      public function addDisplayObject3D(do3d:DisplayObject3D, recurse:Boolean = false) : void
      {
         if(!do3d)
         {
            return;
         }
         displayObjects[do3d] = do3d;
         dispatchEvent(new ViewportLayerEvent(ViewportLayerEvent.CHILD_ADDED,do3d,this));
         if(recurse)
         {
            do3d.addChildrenToLayer(do3d,this);
         }
      }
      
      public function removeDisplayObject3D(do3d:DisplayObject3D) : void
      {
         displayObjects[do3d] = null;
         dispatchEvent(new ViewportLayerEvent(ViewportLayerEvent.CHILD_REMOVED,do3d,this));
      }
      
      private function unlinkChild(do3d:DisplayObject3D, e:ViewportLayerEvent = null) : void
      {
         layers[do3d] = null;
         dispatchEvent(new ViewportLayerEvent(ViewportLayerEvent.CHILD_REMOVED,do3d));
      }
      
      public function getLayerObjects(ar:Array = null) : Array
      {
         var do3d:DisplayObject3D = null;
         var vpl:ViewportLayer = null;
         if(!ar)
         {
            ar = new Array();
         }
         for each(do3d in this.displayObjects)
         {
            if(do3d)
            {
               ar.push(do3d);
            }
         }
         for each(vpl in childLayers)
         {
            vpl.getLayerObjects(ar);
         }
         return ar;
      }
   }
}

