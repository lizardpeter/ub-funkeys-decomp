class UtilsClasses.LoaderI extends MovieClip
{
   function LoaderI()
   {
      super();
      this.cont = new Array();
   }
   function LoadClips(Clips, aMC)
   {
      this.aClips = Clips;
      this.mLoader = aMC;
      for(var _loc2_ = 0; _loc2_ < this.aClips.length; _loc2_++)
      {
         this.cont[_loc2_] = aMC.createEmptyMovieClip("container" + _loc2_, 100 + _loc2_);
         this.cont[_loc2_].loadMovie(this.aClips[_loc2_]);
      }
      this.LoadComplete = false;
      aMC.onEnterFrame = UtilsClasses.DelegateX.create(this, this.EnterFrameHandler);
   }
   function EnterFrameHandler(Void)
   {
      for(var _loc2_ = 0; _loc2_ < this.aClips.length; _loc2_++)
      {
         if(this.cont[_loc2_]._height == 0)
         {
            return;
         }
      }
      this.LoadComplete = true;
      delete this.mLoader.onEnterFrame;
      this.onCompleteLoad();
   }
   function onCompleteLoad(Void)
   {
   }
}
