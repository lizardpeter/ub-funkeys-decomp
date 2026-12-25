class wallball.NinjaClip extends wallball.Clip3D
{
   function NinjaClip()
   {
      super();
      this.stop();
   }
   function onInitialize(nXPos, nYPos, nZPos, bFlipping) /*: 7 5 4 6 3 */
   {
      super.onInitialize(nXPos, nYPos, nZPos);
      this._bGoingRight = nXPos < 0;
      this._nBottom = nYPos;
      this._nXScale = this._bGoingRight ? 100 : -100;
      this._nXVel = this._bGoingRight ? 50 : -50;
      this._nRotation = this._bGoingRight ? 360 : -360;
      this._bFlipping = bFlipping;
      if(bFlipping)
      {
         this.gotoAndStop(2);
         this._nFrames = 0;
         this._nYVel = 60;
         this._nGravity = 8;
      }
      this._nRadius = 100;
   }
   function pauseNinja(bPause)
   {
      if(bPause)
      {
         this._smcRun.stop();
      }
      else
      {
         this._smcRun.play();
      }
   }
   function updateMovement()
   {
      this._nXPos += this._nXVel;
      if(this._bFlipping)
      {
         this.updateFlip();
      }
      this.renderPerspective();
   }
   function updateFlip()
   {
      if(this._nFrames >= 2 * this._nYVel / this._nGravity)
      {
         this._nYPos = this._nBottom;
         this._rotation = 0;
         this._nFrames = 0;
      }
      else
      {
         this._nFrames++;
         this._nYPos = this._nBottom - (this._nYVel * this._nFrames + 0.5 * -this._nGravity * (this._nFrames * this._nFrames));
         this._rotation = this._nRotation * (this._nFrames / (2 * this._nYVel / this._nGravity));
      }
   }
   function ninjaHit(nBonusMultiplier)
   {
      this.onEnterFrame = this.updateFade;
   }
   function updateFade()
   {
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
}
