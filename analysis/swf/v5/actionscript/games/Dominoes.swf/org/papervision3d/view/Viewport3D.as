package org.papervision3d.view
{
   import flash.display.Sprite;
   import flash.display.StageAlign;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import org.papervision3d.core.culling.DefaultLineCuller;
   import org.papervision3d.core.culling.DefaultParticleCuller;
   import org.papervision3d.core.culling.DefaultTriangleCuller;
   import org.papervision3d.core.culling.ILineCuller;
   import org.papervision3d.core.culling.IParticleCuller;
   import org.papervision3d.core.culling.ITriangleCuller;
   import org.papervision3d.core.culling.RectangleLineCuller;
   import org.papervision3d.core.culling.RectangleParticleCuller;
   import org.papervision3d.core.culling.RectangleTriangleCuller;
   import org.papervision3d.core.culling.ViewportObjectFilter;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.core.render.IRenderEngine;
   import org.papervision3d.core.render.command.IRenderListItem;
   import org.papervision3d.core.render.command.RenderableListItem;
   import org.papervision3d.core.render.data.RenderHitData;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.core.utils.InteractiveSceneManager;
   import org.papervision3d.core.view.IViewport3D;
   import org.papervision3d.objects.DisplayObject3D;
   import org.papervision3d.view.layer.ViewportBaseLayer;
   import org.papervision3d.view.layer.ViewportLayer;
   
   public class Viewport3D extends Sprite implements IViewport3D
   {
      
      public var interactiveSceneManager:InteractiveSceneManager;
      
      public var lastRenderList:Array;
      
      public var cullingRectangle:Rectangle;
      
      protected var _interactive:Boolean;
      
      private var stageScaleModeSet:Boolean = false;
      
      protected var _autoCulling:Boolean;
      
      protected var _viewportObjectFilter:ViewportObjectFilter;
      
      public var particleCuller:IParticleCuller;
      
      protected var _height:Number;
      
      protected var _width:Number;
      
      public var lineCuller:ILineCuller;
      
      protected var _layerInstances:Dictionary;
      
      protected var _autoScaleToStage:Boolean;
      
      public var triangleCuller:ITriangleCuller;
      
      protected var _lastRenderer:IRenderEngine;
      
      protected var _hWidth:Number;
      
      protected var _containerSprite:ViewportBaseLayer;
      
      protected var _hHeight:Number;
      
      public var sizeRectangle:Rectangle;
      
      protected var renderHitData:RenderHitData;
      
      protected var _autoClipping:Boolean;
      
      public function Viewport3D(viewportWidth:Number = 640, viewportHeight:Number = 480, autoScaleToStage:Boolean = false, interactive:Boolean = false, autoClipping:Boolean = true, autoCulling:Boolean = true)
      {
         super();
         init();
         this.interactive = interactive;
         this.viewportWidth = viewportWidth;
         this.viewportHeight = viewportHeight;
         this.autoClipping = autoClipping;
         this.autoCulling = autoCulling;
         this.autoScaleToStage = autoScaleToStage;
         this._layerInstances = new Dictionary(true);
      }
      
      public function set viewportWidth(width:Number) : void
      {
         _width = width;
         _hWidth = width / 2;
         containerSprite.x = _hWidth;
         cullingRectangle.x = -_hWidth;
         cullingRectangle.width = width;
         sizeRectangle.width = width;
         if(_autoClipping)
         {
            scrollRect = sizeRectangle;
         }
      }
      
      public function get autoCulling() : Boolean
      {
         return _autoCulling;
      }
      
      protected function onStageResize(event:Event = null) : void
      {
         if(_autoScaleToStage)
         {
            viewportWidth = stage.stageWidth;
            viewportHeight = stage.stageHeight;
         }
      }
      
      public function set autoCulling(culling:Boolean) : void
      {
         if(culling)
         {
            triangleCuller = new RectangleTriangleCuller(cullingRectangle);
            particleCuller = new RectangleParticleCuller(cullingRectangle);
            lineCuller = new RectangleLineCuller(cullingRectangle);
         }
         else if(!culling)
         {
            triangleCuller = new DefaultTriangleCuller();
            particleCuller = new DefaultParticleCuller();
            lineCuller = new DefaultLineCuller();
         }
         _autoCulling = culling;
      }
      
      public function getChildLayer(do3d:DisplayObject3D, createNew:Boolean = true, recurse:Boolean = true) : ViewportLayer
      {
         return containerSprite.getChildLayer(do3d,createNew,recurse);
      }
      
      protected function init() : void
      {
         this.renderHitData = new RenderHitData();
         lastRenderList = new Array();
         sizeRectangle = new Rectangle();
         cullingRectangle = new Rectangle();
         _containerSprite = new ViewportBaseLayer(this);
         _containerSprite.doubleClickEnabled = true;
         addChild(_containerSprite);
         addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
         addEventListener(Event.REMOVED_FROM_STAGE,onRemovedFromStage);
      }
      
      public function get autoClipping() : Boolean
      {
         return _autoClipping;
      }
      
      public function updateAfterRender(renderSessionData:RenderSessionData) : void
      {
         var vpl:ViewportLayer = null;
         if(interactive)
         {
            interactiveSceneManager.updateAfterRender();
         }
         if(renderSessionData.renderLayers)
         {
            for each(vpl in renderSessionData.renderLayers)
            {
               vpl.updateInfo();
               vpl.sortChildLayers();
               vpl.updateAfterRender();
            }
         }
         else
         {
            containerSprite.updateInfo();
            containerSprite.updateAfterRender();
         }
         containerSprite.sortChildLayers();
      }
      
      protected function onAddedToStage(event:Event) : void
      {
         if(_autoScaleToStage)
         {
            setStageScaleMode();
         }
         stage.addEventListener(Event.RESIZE,onStageResize);
         onStageResize();
      }
      
      public function get containerSprite() : ViewportLayer
      {
         return _containerSprite;
      }
      
      public function set autoClipping(clip:Boolean) : void
      {
         if(clip)
         {
            scrollRect = sizeRectangle;
         }
         else
         {
            scrollRect = null;
         }
         _autoClipping = clip;
      }
      
      protected function setStageScaleMode() : void
      {
         if(!stageScaleModeSet)
         {
            PaperLogger.info("Viewport autoScaleToStage : Papervision has changed the Stage scale mode.");
            stage.align = StageAlign.TOP_LEFT;
            stage.scaleMode = StageScaleMode.NO_SCALE;
            stageScaleModeSet = true;
         }
      }
      
      public function accessLayerFor(rc:RenderableListItem, setInstance:Boolean = false) : ViewportLayer
      {
         var do3d:DisplayObject3D = null;
         if(rc.renderableInstance)
         {
            do3d = rc.renderableInstance.instance;
            do3d = do3d.parentContainer ? do3d.parentContainer : do3d;
            if(containerSprite.layers[do3d])
            {
               if(setInstance)
               {
                  do3d.container = containerSprite.layers[do3d];
               }
               return containerSprite.layers[do3d];
            }
            if(do3d.useOwnContainer)
            {
               return containerSprite.getChildLayer(do3d,true,true);
            }
         }
         return containerSprite;
      }
      
      public function get viewportWidth() : Number
      {
         return _width;
      }
      
      public function set interactive(b:Boolean) : void
      {
         if(b != _interactive)
         {
            if(_interactive && Boolean(interactiveSceneManager))
            {
               interactiveSceneManager.destroy();
               interactiveSceneManager = null;
            }
            _interactive = b;
            if(b)
            {
               interactiveSceneManager = new InteractiveSceneManager(this);
            }
         }
      }
      
      public function set viewportObjectFilter(vof:ViewportObjectFilter) : void
      {
         _viewportObjectFilter = vof;
      }
      
      public function set autoScaleToStage(scale:Boolean) : void
      {
         _autoScaleToStage = scale;
         if(scale && stage != null)
         {
            setStageScaleMode();
            onStageResize();
         }
      }
      
      public function set viewportHeight(height:Number) : void
      {
         _height = height;
         _hHeight = height / 2;
         containerSprite.y = _hHeight;
         cullingRectangle.y = -_hHeight;
         cullingRectangle.height = height;
         sizeRectangle.height = height;
         if(_autoClipping)
         {
            scrollRect = sizeRectangle;
         }
      }
      
      public function updateBeforeRender(renderSessionData:RenderSessionData) : void
      {
         var vpl:ViewportLayer = null;
         lastRenderList.length = 0;
         if(renderSessionData.renderLayers)
         {
            for each(vpl in renderSessionData.renderLayers)
            {
               vpl.updateBeforeRender();
            }
         }
         else
         {
            _containerSprite.updateBeforeRender();
         }
         _layerInstances = new Dictionary(true);
      }
      
      public function hitTestMouse() : RenderHitData
      {
         var p:Point = new Point(containerSprite.mouseX,containerSprite.mouseY);
         return hitTestPoint2D(p);
      }
      
      public function get interactive() : Boolean
      {
         return _interactive;
      }
      
      public function get autoScaleToStage() : Boolean
      {
         return _autoScaleToStage;
      }
      
      public function hitTestPointObject(point:Point, object:DisplayObject3D) : RenderHitData
      {
         var rli:RenderableListItem = null;
         var rhd:RenderHitData = null;
         var rc:IRenderListItem = null;
         var i:uint = 0;
         if(interactive)
         {
            rhd = new RenderHitData();
            i = lastRenderList.length;
            while(true)
            {
               rc = lastRenderList[--i];
               if(!rc)
               {
                  break;
               }
               if(rc is RenderableListItem)
               {
                  rli = rc as RenderableListItem;
                  if(rli.renderableInstance is Triangle3D)
                  {
                     if(Triangle3D(rli.renderableInstance).instance == object)
                     {
                        rhd = rli.hitTestPoint2D(point,rhd);
                        if(rhd.hasHit)
                        {
                           return rhd;
                        }
                     }
                  }
               }
            }
         }
         return new RenderHitData();
      }
      
      public function hitTestPoint2D(point:Point) : RenderHitData
      {
         var rli:RenderableListItem = null;
         var rhd:RenderHitData = null;
         var rc:IRenderListItem = null;
         var i:uint = 0;
         renderHitData.clear();
         if(interactive)
         {
            rhd = renderHitData;
            i = lastRenderList.length;
            while(true)
            {
               rc = lastRenderList[--i];
               if(!rc)
               {
                  break;
               }
               if(rc is RenderableListItem)
               {
                  rli = rc as RenderableListItem;
                  rhd = rli.hitTestPoint2D(point,rhd);
                  if(rhd.hasHit)
                  {
                     return rhd;
                  }
               }
            }
         }
         return renderHitData;
      }
      
      protected function onRemovedFromStage(event:Event) : void
      {
         stage.removeEventListener(Event.RESIZE,onStageResize);
      }
      
      public function get viewportHeight() : Number
      {
         return _height;
      }
      
      public function destroy() : void
      {
         if(interactiveSceneManager)
         {
            interactiveSceneManager.destroy();
            interactiveSceneManager = null;
         }
         lastRenderList = null;
      }
      
      public function get viewportObjectFilter() : ViewportObjectFilter
      {
         return _viewportObjectFilter;
      }
   }
}

