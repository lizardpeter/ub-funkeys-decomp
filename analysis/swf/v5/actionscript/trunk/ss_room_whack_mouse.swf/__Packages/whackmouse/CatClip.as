class whackmouse.CatClip extends whackmouse.MouseClip
{
   var _parent;
   var _smcAnimation;
   var gotoAndStop;
   var onEnterFrame;
   var stop;
   function CatClip()
   {
      super();
      this.stop();
   }
   function showCatScream(bShow)
   {
      trace(bShow);
      if(bShow)
      {
         this.gotoAndStop(2);
         this._smcAnimation.stop();
      }
      else
      {
         this.gotoAndStop(1);
      }
   }
   function seeDog(bSee)
   {
      if(bSee)
      {
         whackmouse.SoundController.getInstance().playCatScream();
         this.gotoAndStop(2);
         this._smcAnimation.gotoAndPlay(1);
      }
      else
      {
         this._smcAnimation.gotoAndPlay(14);
      }
      this.onEnterFrame = this.monitorScare;
   }
   function monitorScare()
   {
      if(this._smcAnimation._currentframe == 13)
      {
         this._smcAnimation.stop();
      }
      else if(this._smcAnimation._currentframe == this._smcAnimation._totalframes)
      {
         this.onEnterFrame = undefined;
         this.gotoAndStop(1);
         this._parent.catsBack();
      }
   }
}
