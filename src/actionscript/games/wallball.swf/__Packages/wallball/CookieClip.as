class wallball.CookieClip extends wallball.Clip3D
{
   function CookieClip()
   {
      super();
      this._visible = false;
   }
   function onInitialize(nXPos, nYPos, nZPos) /*: 6 4 3 5 */
   {
      super.onInitialize(nXPos, nYPos, nZPos);
      this._nZVel = 20;
      this._nCookieBonus = 0;
   }
   function onNinjaHit()
   {
      this._nXVel = arkadium.Utility.getRandom(-10, 10);
      this._nZVel *= -1;
      if(this._nCookieBonus < 5)
      {
         this._nCookieBonus++;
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
