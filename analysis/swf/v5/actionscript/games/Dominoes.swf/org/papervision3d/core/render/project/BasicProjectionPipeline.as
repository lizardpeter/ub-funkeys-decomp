package org.papervision3d.core.render.project
{
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class BasicProjectionPipeline extends ProjectionPipeline
   {
      
      public function BasicProjectionPipeline()
      {
         super();
         init();
      }
      
      protected function init() : void
      {
      }
      
      override public function project(renderSessionData:RenderSessionData) : void
      {
         var p:DisplayObject3D = null;
         var test:Number = NaN;
         renderSessionData.camera.transformView();
         var objects:Array = renderSessionData.renderObjects;
         var i:Number = objects.length;
         if(renderSessionData.camera.useProjectionMatrix)
         {
            for each(p in objects)
            {
               if(p.visible)
               {
                  if(renderSessionData.viewPort.viewportObjectFilter)
                  {
                     test = renderSessionData.viewPort.viewportObjectFilter.testObject(p);
                     if(test)
                     {
                        projectObject(p,renderSessionData,test);
                     }
                     else
                     {
                        ++renderSessionData.renderStatistics.filteredObjects;
                     }
                  }
                  else
                  {
                     projectObject(p,renderSessionData,1);
                  }
               }
            }
         }
         else
         {
            for each(p in objects)
            {
               if(p.visible)
               {
                  if(renderSessionData.viewPort.viewportObjectFilter)
                  {
                     test = renderSessionData.viewPort.viewportObjectFilter.testObject(p);
                     if(test)
                     {
                        projectObject(p,renderSessionData,test);
                     }
                     else
                     {
                        ++renderSessionData.renderStatistics.filteredObjects;
                     }
                  }
                  else
                  {
                     projectObject(p,renderSessionData,1);
                  }
               }
            }
         }
      }
      
      protected function projectObject(object:DisplayObject3D, renderSessionData:RenderSessionData, test:Number) : void
      {
         object.cullTest = test;
         if(object.parent)
         {
            object.project(object.parent as DisplayObject3D,renderSessionData);
         }
         else
         {
            object.project(renderSessionData.camera,renderSessionData);
         }
      }
   }
}

