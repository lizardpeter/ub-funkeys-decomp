class wallball.CandyClip extends wallball.Clip3D
{
   var _nXPos;
   var _nXVel;
   var _nZPos;
   var _nZVel;
   var cacheAsBitmap;
   var gotoAndStop;
   var renderPerspective;
   function CandyClip()
   {
      super();
      this.cacheAsBitmap = true;
      this.gotoAndStop(arkadium.Utility.getRandom(1,4));
   }
   function onInitialize(nXPos, nYPos, nZPos)
   {
      super.onInitialize(nXPos,nYPos,nZPos);
      this._nXVel = arkadium.Utility.getRandom(-5,5);
      this._nZVel = -10;
   }
   function updateMovement()
   {
      this._nXPos += this._nXVel;
      this._nZPos += this._nZVel;
      this.renderPerspective();
   }
}
