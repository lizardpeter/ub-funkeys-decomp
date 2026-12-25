class wallball.Point extends wallball.Clip3D
{
   var _nXPos;
   var _nXVel;
   var _nYPos;
   var _nYVel;
   var _nZPos;
   var _nZVel;
   function Point()
   {
      super();
   }
   function updateMovement()
   {
      this._nXPos += this._nXVel;
      this._nYPos += this._nYVel;
      this._nZPos += this._nZVel;
      this.renderPerspective();
   }
}
