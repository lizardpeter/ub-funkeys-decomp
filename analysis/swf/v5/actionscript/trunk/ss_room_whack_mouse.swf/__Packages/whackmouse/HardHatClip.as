class whackmouse.HardHatClip extends whackmouse.MouseClip
{
   var _bFirstHit;
   var _bHatHit;
   var _bSecondHit;
   var _bWaitingForPaw;
   var _smcAnimation;
   var _smcHat;
   function HardHatClip()
   {
      super();
      this._smcAnimation._smcHat.stop();
   }
   function startRise(nRiseVelocity, nWaitTime, nFallVelocity)
   {
      super.startRise(nRiseVelocity,nWaitTime * 2,nFallVelocity);
      this._smcHat.gotoAndStop(1);
      this._bHatHit = false;
      this._bFirstHit = false;
      this._bSecondHit = false;
   }
   function performHit()
   {
      if(this._bHatHit)
      {
         super.performHit();
      }
      else
      {
         this._smcHat.play();
         this._bHatHit = true;
         this._bWaitingForPaw = false;
         whackmouse.SoundController.getInstance().playHardHadHit();
      }
   }
}
