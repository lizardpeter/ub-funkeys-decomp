class wallball.ScoreStar extends wallball.Clip3D
{
   var _smcStar;
   var gotoAndStop;
   var onEnterFrame;
   var removeMovieClip;
   var stop;
   function ScoreStar()
   {
      super();
      this.stop();
   }
   function startAnimation(nBonusID, nXPos, nYPos, nZPos)
   {
      this.gotoAndStop(nBonusID);
      this._smcStar._xscale = this._smcStar._yscale = 200;
      this._smcStar.gotoAndPlay(1);
      super.onInitialize(nXPos,nYPos,nZPos);
      super.renderPerspective();
      wallball.Main.getInstance()._cSoundManager.playSoundName("Bonus_" + nBonusID);
      this.onEnterFrame = this.monitorAnimation;
   }
   function monitorAnimation()
   {
      if(this._smcStar._currentframe == this._smcStar._totalframes)
      {
         this.removeMovieClip();
      }
   }
}
