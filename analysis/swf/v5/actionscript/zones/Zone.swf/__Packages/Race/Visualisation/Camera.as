class Race.Visualisation.Camera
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
      if(_loc2_.x > 0 && _loc2_.y > 0)
      {
         this.RenderMovieClip.dispatchRCCarsNode({x:_loc2_.x + 400,y:_loc2_.y + 300});
      }
      this.RenderLogic.RenderArea(_loc2_.x,_loc2_.y);
   }
}
