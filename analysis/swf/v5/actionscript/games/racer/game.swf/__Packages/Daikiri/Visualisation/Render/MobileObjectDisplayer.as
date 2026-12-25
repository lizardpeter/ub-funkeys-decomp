class Daikiri.Visualisation.Render.MobileObjectDisplayer
{
   var world;
   function MobileObjectDisplayer()
   {
   }
   function Initialize(renderMovieClip, w)
   {
      this.world = w;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.world.MobileObjects.length)
      {
         _loc3_ = renderMovieClip["carro" + _loc2_];
         this.world.MobileObjects[_loc2_].SetMovieClip(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function Render(areaStartX, areaStartY)
   {
      var _loc4_ = false;
      var _loc5_ = false;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.world.MobileObjects.length)
      {
         this.world.MobileObjects[_loc3_].Render();
         _loc2_ = _loc3_ + 1;
         while(_loc2_ < this.world.MobileObjects.length)
         {
            _loc4_ = this.world.MobileObjects[_loc3_].Physics.Position.y < this.world.MobileObjects[_loc2_].Physics.Position.y;
            _loc5_ = this.world.MobileObjects[_loc3_].MobileObjMovieClip.getDepth() < this.world.MobileObjects[_loc2_].MobileObjMovieClip.getDepth();
            if(_loc4_ && !_loc5_ || !_loc4_ && _loc5_)
            {
               this.world.MobileObjects[_loc3_].MobileObjMovieClip.swapDepths(this.world.MobileObjects[_loc2_].MobileObjMovieClip);
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
}
