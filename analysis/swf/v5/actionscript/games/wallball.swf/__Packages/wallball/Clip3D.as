class wallball.Clip3D extends MovieClip
{
   var _nFocalLength;
   var _nRadius;
   var _nXPos;
   var _nXScale;
   var _nXVanishPoint;
   var _nXVel;
   var _nYPos;
   var _nYVanishPoint;
   var _nYVel;
   var _nZPos;
   var _nZVel;
   function Clip3D()
   {
      super();
      this._nFocalLength = 250;
      this._nXVanishPoint = Stage.width / 2;
      this._nYVanishPoint = Stage.height / 2 - 300;
      this._nXPos = 0;
      this._nYPos = -5;
      this._nZPos = 0;
      this._nRadius = 10;
   }
   function onInitialize(nXPos, nYPos, nZPos)
   {
      this._nXPos = nXPos;
      this._nYPos = nYPos;
      this._nZPos = nZPos;
      this._nXVel = 0;
      this._nYVel = 0;
      this._nZVel = 0;
      this._nXScale = 100;
   }
   function renderPerspective()
   {
      var _loc2_;
      if(this._nZPos > - this._nFocalLength)
      {
         _loc2_ = this._nFocalLength / (this._nFocalLength + this._nZPos);
         this._xscale = _loc2_ * this._nXScale;
         this._yscale = _loc2_ * 100;
         this._x = this._nXVanishPoint + this._nXPos * _loc2_;
         this._y = this._nYVanishPoint + this._nYPos * _loc2_;
         this._visible = true;
      }
      else
      {
         this._visible = false;
      }
   }
   function isColliding(oClip)
   {
      var _loc4_ = this._nXPos - oClip._nXPos;
      var _loc5_ = this._nYPos - oClip._nYPos;
      var _loc3_ = this._nZPos - oClip._nZPos;
      var _loc6_ = Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_ + _loc3_ * _loc3_);
      return _loc6_ < this._nRadius + oClip._nRadius;
   }
}
