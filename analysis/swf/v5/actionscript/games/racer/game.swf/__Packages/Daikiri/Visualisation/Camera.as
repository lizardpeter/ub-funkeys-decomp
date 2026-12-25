class Daikiri.Visualisation.Camera
{
   var CameraLogic;
   var RenderLogic;
   var RenderMovieClip;
   var World;
   function Camera()
   {
   }
   function Initialize(rendLogic, cameraLogic, renderMovieClip, world, screenWidth, screenHeight)
   {
      this.World = world;
      this.RenderMovieClip = renderMovieClip;
      this.RenderLogic = rendLogic;
      this.CameraLogic = cameraLogic;
      this.CameraLogic.Initialize(this.RenderMovieClip,this.World,screenWidth,screenHeight);
   }
   function Render()
   {
      var _loc3_;
      if(this.CameraLogic.RenderingAreaSizeChanged())
      {
         _loc3_ = this.CameraLogic.GetRenderingAreaSize();
         this.RenderLogic.SetRenderAreaSize(_loc3_.width,_loc3_.height);
      }
      var _loc2_ = this.CameraLogic.GetRenderingAreaPosition();
      this.RenderMovieClip._x = (- _loc2_.x) * this.RenderMovieClip._xscale / 100;
      this.RenderMovieClip._y = (- _loc2_.y) * this.RenderMovieClip._yscale / 100;
      this.RenderLogic.RenderArea(_loc2_.x,_loc2_.y);
   }
}
