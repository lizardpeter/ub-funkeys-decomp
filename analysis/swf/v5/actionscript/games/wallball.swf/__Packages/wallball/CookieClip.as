class wallball.CookieClip extends wallball.Clip3D
{
   var _nCookieBonus;
   var _nXPos;
   var _nXVel;
   var _nZPos;
   var _nZVel;
   var _visible;
   function CookieClip()
   {
      super();
      this._visible = false;
   }
   function onInitialize(nXPos, nYPos, nZPos)
   {
      super.onInitialize(nXPos,nYPos,nZPos);
      this._nZVel = 20;
      this._nCookieBonus = 0;
   }
   function onNinjaHit()
   {
      this._nXVel = arkadium.Utility.getRandom(-10,10);
      this._nZVel *= -1;
      if(this._nCookieBonus < 5)
      {
         this._nCookieBonus = this._nCookieBonus + 1;
      }
      return this._nCookieBonus;
   }
   function getCookieBonus()
   {
      return this._nCookieBonus;
   }
   function updateMovement()
   {
      this._nXPos += this._nXVel;
      this._nZPos += this._nZVel;
      this.renderPerspective();
   }
}
