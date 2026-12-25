class Race.Visualisation.CameraLogic.MobileObjView implements Race.Visualisation.CameraLogic.CameraLogic
{
   var MaxXPosition;
   var MaxYPosition;
   var ObjectiveVector;
   var Objetive;
   var ScreenHeight;
   var ScreenWidth;
   var World;
   var sizeObject = new Object();
   var positionObject = new Object();
   var lastX = -500;
   var lastY = -500;
   var ActualObjetiveXMargin = 0;
   var ActualObjetiveYMargin = 0;
   function MobileObjView()
   {
   }
   function Initialize(renderMovieClip, world, screenWidth, screenHeight)
   {
      this.ScreenWidth = screenWidth;
      this.ScreenHeight = screenHeight;
      this.World = world;
      this.ObjectiveVector = new Race.Physics.Base.Vector(this.ScreenWidth / 2,this.ScreenHeight / 2);
      this.MaxXPosition = this.World.Terrain.Width - this.ScreenWidth;
      this.MaxYPosition = this.World.Terrain.Height - this.ScreenHeight;
   }
   function RenderingAreaSizeChanged()
   {
      return false;
   }
   function GetRenderingAreaSize()
   {
      this.sizeObject.width = 800;
      this.sizeObject.height = 600;
      return this.sizeObject;
   }
   function GetRenderingAreaPosition()
   {
      var _loc2_ = new Race.Physics.Base.Vector(0,0);
      var _loc3_;
      _loc2_.copy(this.Objetive.Physics.Displacement);
      _loc2_.mult(5);
      _loc3_ = this.ObjectiveVector.minusNew(_loc2_);
      this.ActualObjetiveXMargin = _loc3_.x;
      this.ActualObjetiveYMargin = _loc3_.y;
      var _loc5_ = this.Objetive.MobileObjMovieClip._x - this.ActualObjetiveXMargin;
      var _loc4_ = this.Objetive.MobileObjMovieClip._y - this.ActualObjetiveYMargin;
      this.positionObject.x = _loc5_ >= 0 ? _loc5_ : 0;
      this.positionObject.y = _loc4_ >= 0 ? _loc4_ : 0;
      this.positionObject.x = this.positionObject.x <= this.MaxXPosition ? this.positionObject.x : this.MaxXPosition;
      this.positionObject.y = this.positionObject.y <= this.MaxYPosition ? this.positionObject.y : this.MaxYPosition;
      return this.positionObject;
   }
   function AttachCameraTo(object)
   {
      this.Objetive = object;
   }
}
