class wallball.CandyClip extends wallball.Clip3D
{
   function CandyClip()
   {
      super();
      this.cacheAsBitmap = true;
      this.gotoAndStop(arkadium.Utility.getRandom(1, 4));
   }
   function onInitialize(nXPos, nYPos, nZPos) /*: 6 4 3 5 */
   {
      super.onInitialize(nXPos, nYPos, nZPos);
      this._nXVel = arkadium.Utility.getRandom(-5, 5);
      this._nZVel = -10;
   }
   function updateMovement()
   {
      this._nXPos += this._nXVel;
      this._nZPos += this._nZVel;
      this.renderPerspective();
   }
}
