class UtilsClasses.LoaderI extends MovieClip
{
   var LoadComplete;
   var aClips;
   var cont;
   var mLoader;
   function LoaderI()
   {
      super();
      this.cont = new Array();
   }
   function LoadClips(Clips, aMC)
   {
      this.aClips = Clips;
      this.mLoader = aMC;
      var _loc2_ = 0;
      while(_loc2_ < this.aClips.length)
      {
         this.cont[_loc2_] = aMC.createEmptyMovieClip("container" + _loc2_,100 + _loc2_);
         this.cont[_loc2_].loadMovie(this.aClips[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.LoadComplete = false;
      aMC.onEnterFrame = UtilsClasses.DelegateX.create(this,this.EnterFrameHandler);
   }
   function EnterFrameHandler(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.aClips.length)
      {
         if(this.cont[_loc2_]._height == 0)
         {
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      this.LoadComplete = true;
      delete this.mLoader.onEnterFrame;
      this.onCompleteLoad();
   }
   function onCompleteLoad(Void)
   {
   }
}
