class Vector
{
   function Vector(thexLoc, theyLoc, thevelocity, theangle) /*: 6 3 4 2 5 */
   {
      this.xLoc = thexLoc;
      this.yLoc = theyLoc;
      this.velocity = thevelocity;
      this.setAngle(theangle);
   }
   function setAngle(angle)
   {
      this.angleD = angle;
      this.angleR = this.angleD * 3.141592653589793 / 180;
   }
   function doNextStep()
   {
      this.xLoc += this.velocity * Math.cos(this.angleR) / _root.energyVariable;
      this.yLoc += this.velocity * Math.sin(this.angleR) / _root.energyVariable;
   }
}
