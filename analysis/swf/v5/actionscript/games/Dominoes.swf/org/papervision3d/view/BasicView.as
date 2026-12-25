package org.papervision3d.view
{
   import org.papervision3d.cameras.Camera3D;
   import org.papervision3d.cameras.CameraType;
   import org.papervision3d.cameras.DebugCamera3D;
   import org.papervision3d.cameras.SpringCamera3D;
   import org.papervision3d.core.view.IView;
   import org.papervision3d.objects.DisplayObject3D;
   import org.papervision3d.render.BasicRenderEngine;
   import org.papervision3d.scenes.Scene3D;
   
   public class BasicView extends AbstractView implements IView
   {
      
      public function BasicView(viewportWidth:Number = 640, viewportHeight:Number = 480, scaleToStage:Boolean = true, interactive:Boolean = false, cameraType:String = "Target")
      {
         super();
         scene = new Scene3D();
         viewport = new Viewport3D(viewportWidth,viewportHeight,scaleToStage,interactive);
         addChild(viewport);
         renderer = new BasicRenderEngine();
         switch(cameraType)
         {
            case CameraType.DEBUG:
               _camera = new DebugCamera3D(viewport);
               break;
            case CameraType.TARGET:
               _camera = new Camera3D(60);
               _camera.target = DisplayObject3D.ZERO;
               break;
            case CameraType.SPRING:
               _camera = new SpringCamera3D();
               _camera.target = DisplayObject3D.ZERO;
               break;
            case CameraType.FREE:
            default:
               _camera = new Camera3D(60);
         }
         cameraAsCamera3D.update(viewport.sizeRectangle);
      }
      
      public function get cameraAsDebugCamera3D() : DebugCamera3D
      {
         return _camera as DebugCamera3D;
      }
      
      public function get cameraAsCamera3D() : Camera3D
      {
         return _camera as Camera3D;
      }
   }
}

