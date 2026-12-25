class whackmouse.PawClip extends MovieClip
{
   var _bHurtPaw;
   var _mcCatClip;
   var _nIndex;
   var onEnterFrame;
   function PawClip()
   {
      super();
      this.stop();
   }
   function onInitialize(nIndex, mcCatClip)
   {
      this._nIndex = nIndex;
      this._mcCatClip = mcCatClip;
   }
   function releasePaw(mcHoleClip)
   {
      this.gotoAndStop(1);
      this.onEnterFrame = this.monitorAnimation;
   }
   function monitorAnimation()
   {
      this.nextFrame();
      if(this._currentframe == 6)
      {
         this._parent.performHit(this._nIndex);
      }
      else if(this._currentframe == this._totalframes)
      {
         this.stop();
         this.onEnterFrame = undefined;
         if(this._bHurtPaw)
         {
            this.showHurtPaw(false);
         }
      }
      this.nextFrame();
   }
   function showHurtPaw(bShow)
   {
      whackmouse.SoundController.getInstance().playCatScream();
      this._bHurtPaw = bShow;
      this._mcCatClip.showCatScream(bShow);
   }
}
