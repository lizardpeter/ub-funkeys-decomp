class Race.Visualisation.Render.MobileObjectDisplayer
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
         _loc3_ = renderMovieClip.createEmptyMovieClip("carro" + _loc2_,renderMovieClip.RACE_CONTROLLER_DEPTH + _loc2_ + 1);
         this.world.MobileObjects[_loc2_].SetMovieClip(_loc3_,renderMovieClip);
         _loc2_ = _loc2_ + 1;
      }
   }
   function Render(areaStartX, areaStartY)
   {
      var _loc3_ = false;
      var _loc4_ = false;
      var _loc2_ = 0;
      while(_loc2_ < this.world.MobileObjects.length)
      {
         this.world.MobileObjects[_loc2_].Render();
         _loc2_ = _loc2_ + 1;
      }
   }
}
