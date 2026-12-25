class Daikiri.Visualisation.Camera
{
   function Camera()
   {
   }
   function Initialize(rendLogic, cameraLogic, renderMovieClip, world, screenWidth, screenHeight) /*: 8 3 4 6 7 2 5 */
   {
      this.World = world;
      this.RenderMovieClip = renderMovieClip;
      this.RenderLogic = rendLogic;
      this.CameraLogic = cameraLogic;
      this.CameraLogic.Initialize(this.RenderMovieClip, this.World, screenWidth, screenHeight);
   }
   function Render()
   {
      if(this.CameraLogic.RenderingAreaSizeChanged())
      {
         _loc3_ = this.CameraLogic.GetRenderingAreaSize();
         this.RenderLogic.SetRenderAreaSize(_loc3_.width, _loc3_.height);
      }
      var _loc2_ = this.CameraLogic.GetRenderingAreaPosition();
      this.RenderMovieClip._x = -_loc2_.x * this.RenderMovieClip._xscale / 100;
      this.RenderMovieClip._y = -_loc2_.y * this.RenderMovieClip._yscale / 100;
      this.RenderLogic.RenderArea(_loc2_.x, _loc2_.y);
   }
}
