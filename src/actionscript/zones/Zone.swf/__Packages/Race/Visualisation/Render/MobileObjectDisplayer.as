class Race.Visualisation.Render.MobileObjectDisplayer
{
   function MobileObjectDisplayer()
   {
   }
   function Initialize(renderMovieClip, w)
   {
      this.world = w;
      for(var _loc2_ = 0; _loc2_ < this.world.MobileObjects.length; _loc2_++)
      {
         _loc3_ = renderMovieClip.createEmptyMovieClip("carro" + _loc2_, renderMovieClip.RACE_CONTROLLER_DEPTH + _loc2_ + 1);
         this.world.MobileObjects[_loc2_].SetMovieClip(_loc3_, renderMovieClip);
      }
   }
   function Render(areaStartX, areaStartY)
   {
      var _loc3_ = false;
      var _loc4_ = false;
      for(var _loc2_ = 0; _loc2_ < this.world.MobileObjects.length; _loc2_++)
      {
         this.world.MobileObjects[_loc2_].Render();
      }
   }
}
