class airhockey.MovingObject extends MovieClip
{
   var _nBottom;
   var _nBounce;
   var _nLeft;
   var _nMaxVel;
   var _nRadius;
   var _nRight;
   var _nTop;
   var mass;
   var vx;
   var vy;
   function MovingObject()
   {
      super();
      this._nTop = 112;
      this._nBottom = 513;
      this._nLeft = 0;
      this._nRight = 0;
      this._nRadius = 0;
      this._nBounce = 1;
      this.vx = 0;
      this.vy = 0;
      this.mass = 0;
      this._nMaxVel = 0;
   }
   function onIntialize()
   {
   }
   function checkBoundaries()
   {
      if(this._x + this._nRadius > this._nRight)
      {
         this._x = this._nRight - this._nRadius;
         this.vx *= - this._nBounce;
      }
      else if(this._x - this._nRadius < this._nLeft)
      {
         this._x = this._nLeft + this._nRadius;
         this.vx *= - this._nBounce;
      }
      if(this._y + this._nRadius > this._nBottom)
      {
         this._y = this._nBottom - this._nRadius;
         this.vy *= - this._nBounce;
      }
      else if(this._y - this._nRadius < this._nTop)
      {
         this._y = this._nTop + this._nRadius;
         this.vy *= - this._nBounce;
      }
   }
}
