class wallball.Point extends wallball.Clip3D
{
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
