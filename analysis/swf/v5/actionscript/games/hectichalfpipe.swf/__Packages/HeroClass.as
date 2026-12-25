class HeroClass
{
   var heroMc_stg;
   var lowestLandedFrame;
   var lowestTrickFrame;
   var myMovementVector;
   var myName;
   var root;
   var trickStableHeight;
   var trickStableHeightHolder;
   var twistHolder;
   function HeroClass(theRoot, theHeroMc, theName, theLocX, theLocY, theVelocity, theAngle)
   {
      this.root = theRoot;
      this.heroMc_stg = theHeroMc;
      this.myName = theName;
      if(theLocX > 0)
      {
         this.heroMc_stg._xscale = -100;
      }
      this.heroMc_stg.gotoAndStop("turnHead");
      this.myMovementVector = new Vector(theLocX,theLocY,theVelocity,theAngle);
      this.trickStableHeight = -100;
      this.lowestLandedFrame = 20;
      this.lowestTrickFrame = 7;
   }
   function setPosition()
   {
      if(this.myMovementVector.yLoc >= this.root.startBackgroundMove)
      {
         this.heroMc_stg._x = this.myMovementVector.xLoc;
         this.heroMc_stg._y = this.myMovementVector.yLoc;
         this.heroMc_stg._rotation = this.myMovementVector.angleD;
         _root.bkgMc.bkg.bg1.resetDisplay();
      }
      else
      {
         this.twistHolder = -0.01 * (this.myMovementVector.velocity * this.myMovementVector.velocity) + 30;
         if(this.twistHolder > 0)
         {
            if(this.myMovementVector.angleD > 0)
            {
               this.heroMc_stg._rotation = this.myMovementVector.angleD - this.twistHolder;
            }
            else
            {
               this.heroMc_stg._rotation = this.myMovementVector.angleD + this.twistHolder;
            }
         }
         else
         {
            this.heroMc_stg._rotation = this.myMovementVector.angleD;
         }
         _root.bkgMc.bkg.bg1.setDisplay(this.myMovementVector.yLoc);
         this.heroMc_stg._y = this.root.startBackgroundMove + this.root.heightFt;
      }
      if(this.heroMc_stg._currentframe == 1)
      {
         if(this.myMovementVector.yLoc >= 0)
         {
            this.heroMc_stg.restMc.gotoAndStop("landedStanceFrame");
            this.heroMc_stg.restMc.heroStancesMc.gotoAndStop(1 + Math.floor(this.myMovementVector.yLoc / this.root.radius * this.lowestLandedFrame));
         }
         else
         {
            this.heroMc_stg.restMc.gotoAndStop("trickStanceFrame");
            this.trickStableHeightHolder = Math.abs(this.myMovementVector.velocity * 7) - this.trickStableHeight;
            this.heroMc_stg.restMc.heroStancesMc.gotoAndStop(1 + Math.floor(this.myMovementVector.yLoc * -1 / this.trickStableHeightHolder * this.lowestTrickFrame));
         }
      }
   }
   function getVector()
   {
      return this.myMovementVector;
   }
   function setVector(v)
   {
      this.myMovementVector = v;
   }
}
