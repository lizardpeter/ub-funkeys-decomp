package org.papervision3d.render
{
   import flash.geom.Point;
   import org.papervision3d.core.clipping.DefaultClipping;
   import org.papervision3d.core.proto.CameraObject3D;
   import org.papervision3d.core.proto.SceneObject3D;
   import org.papervision3d.core.render.AbstractRenderEngine;
   import org.papervision3d.core.render.IRenderEngine;
   import org.papervision3d.core.render.command.IRenderListItem;
   import org.papervision3d.core.render.command.RenderableListItem;
   import org.papervision3d.core.render.data.RenderHitData;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.core.render.data.RenderStatistics;
   import org.papervision3d.core.render.filter.BasicRenderFilter;
   import org.papervision3d.core.render.filter.IRenderFilter;
   import org.papervision3d.core.render.material.MaterialManager;
   import org.papervision3d.core.render.project.BasicProjectionPipeline;
   import org.papervision3d.core.render.project.ProjectionPipeline;
   import org.papervision3d.core.render.sort.BasicRenderSorter;
   import org.papervision3d.core.render.sort.IRenderSorter;
   import org.papervision3d.core.utils.StopWatch;
   import org.papervision3d.events.RendererEvent;
   import org.papervision3d.view.Viewport3D;
   import org.papervision3d.view.layer.ViewportLayer;
   
   public class BasicRenderEngine extends AbstractRenderEngine implements IRenderEngine
   {
      
      public var clipping:DefaultClipping;
      
      protected var renderDoneEvent:RendererEvent;
      
      public var sorter:IRenderSorter;
      
      public var projectionPipeline:ProjectionPipeline;
      
      protected var renderList:Array;
      
      protected var renderStatistics:RenderStatistics;
      
      protected var cleanRHD:RenderHitData = new RenderHitData();
      
      protected var projectionDoneEvent:RendererEvent;
      
      protected var renderSessionData:RenderSessionData;
      
      protected var stopWatch:StopWatch;
      
      public var filter:IRenderFilter;
      
      public function BasicRenderEngine()
      {
         super();
         init();
      }
      
      protected function doRender(renderSessionData:RenderSessionData, layers:Array = null) : RenderStatistics
      {
         var rc:RenderableListItem = null;
         var vpl:ViewportLayer = null;
         stopWatch.reset();
         stopWatch.start();
         MaterialManager.getInstance().updateMaterialsBeforeRender(renderSessionData);
         filter.filter(renderList);
         sorter.sort(renderList);
         var viewport:Viewport3D = renderSessionData.viewPort;
         while(true)
         {
            rc = renderList.pop();
            if(!rc)
            {
               break;
            }
            vpl = viewport.accessLayerFor(rc,true);
            rc.render(renderSessionData,vpl.graphicsChannel);
            viewport.lastRenderList.push(rc);
            vpl.processRenderItem(rc);
         }
         MaterialManager.getInstance().updateMaterialsAfterRender(renderSessionData);
         renderSessionData.renderStatistics.renderTime = stopWatch.stop();
         renderSessionData.viewPort.updateAfterRender(renderSessionData);
         return renderStatistics;
      }
      
      protected function init() : void
      {
         renderStatistics = new RenderStatistics();
         projectionPipeline = new BasicProjectionPipeline();
         stopWatch = new StopWatch();
         sorter = new BasicRenderSorter();
         filter = new BasicRenderFilter();
         renderList = new Array();
         clipping = null;
         renderSessionData = new RenderSessionData();
         renderSessionData.renderer = this;
         projectionDoneEvent = new RendererEvent(RendererEvent.PROJECTION_DONE,renderSessionData);
         renderDoneEvent = new RendererEvent(RendererEvent.RENDER_DONE,renderSessionData);
      }
      
      override public function renderScene(scene:SceneObject3D, camera:CameraObject3D, viewPort:Viewport3D) : RenderStatistics
      {
         camera.viewport = viewPort.sizeRectangle;
         renderSessionData.scene = scene;
         renderSessionData.camera = camera;
         renderSessionData.viewPort = viewPort;
         renderSessionData.container = viewPort.containerSprite;
         renderSessionData.triangleCuller = viewPort.triangleCuller;
         renderSessionData.particleCuller = viewPort.particleCuller;
         renderSessionData.renderObjects = scene.objects;
         renderSessionData.renderLayers = null;
         renderSessionData.renderStatistics.clear();
         renderSessionData.clipping = clipping;
         if(clipping)
         {
            clipping.reset(renderSessionData);
         }
         viewPort.updateBeforeRender(renderSessionData);
         projectionPipeline.project(renderSessionData);
         if(hasEventListener(RendererEvent.PROJECTION_DONE))
         {
            dispatchEvent(projectionDoneEvent);
         }
         doRender(renderSessionData,null);
         if(hasEventListener(RendererEvent.RENDER_DONE))
         {
            dispatchEvent(renderDoneEvent);
         }
         return renderSessionData.renderStatistics;
      }
      
      public function hitTestPoint2D(point:Point, viewPort3D:Viewport3D) : RenderHitData
      {
         return viewPort3D.hitTestPoint2D(point);
      }
      
      override public function removeFromRenderList(renderCommand:IRenderListItem) : int
      {
         return renderList.splice(renderList.indexOf(renderCommand),1);
      }
      
      override public function addToRenderList(renderCommand:RenderableListItem) : int
      {
         return renderList.push(renderCommand);
      }
      
      private function getLayerObjects(layers:Array) : Array
      {
         var vpl:ViewportLayer = null;
         var array:Array = new Array();
         for each(vpl in layers)
         {
            array = array.concat(vpl.getLayerObjects());
         }
         return array;
      }
      
      public function destroy() : void
      {
         renderDoneEvent = null;
         projectionDoneEvent = null;
         projectionPipeline = null;
         sorter = null;
         filter = null;
         renderStatistics = null;
         renderList = null;
         renderSessionData.destroy();
         renderSessionData = null;
         cleanRHD = null;
         stopWatch = null;
         clipping = null;
      }
      
      public function renderLayers(scene:SceneObject3D, camera:CameraObject3D, viewPort:Viewport3D, layers:Array = null) : RenderStatistics
      {
         renderSessionData.scene = scene;
         renderSessionData.camera = camera;
         renderSessionData.viewPort = viewPort;
         renderSessionData.container = viewPort.containerSprite;
         renderSessionData.triangleCuller = viewPort.triangleCuller;
         renderSessionData.particleCuller = viewPort.particleCuller;
         renderSessionData.renderObjects = getLayerObjects(layers);
         renderSessionData.renderLayers = layers;
         renderSessionData.renderStatistics.clear();
         renderSessionData.clipping = clipping;
         viewPort.updateBeforeRender(renderSessionData);
         projectionPipeline.project(renderSessionData);
         if(hasEventListener(RendererEvent.PROJECTION_DONE))
         {
            dispatchEvent(projectionDoneEvent);
         }
         doRender(renderSessionData);
         if(hasEventListener(RendererEvent.RENDER_DONE))
         {
            dispatchEvent(renderDoneEvent);
         }
         return renderSessionData.renderStatistics;
      }
   }
}

