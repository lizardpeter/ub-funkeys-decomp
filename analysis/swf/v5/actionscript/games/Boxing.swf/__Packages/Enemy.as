class Enemy
{
   var myDazedShortened;
   var myFace;
   var myHitPoints;
   var myHitsToDaze;
   var myHitsToDazeHero;
   var myInitFunction;
   var myMc;
   var myMoveFunction;
   var myName;
   var myPowerLevel;
   var mySpeed;
   function Enemy(theName, theFace, theMc, theMoveFunction, theInitFunction, theHitPoints, theSpeed, thePowerLevel, theHitsToDaze, theDazedShortened, theHitsToDazeHero)
   {
      this.myName = theName;
      this.myFace = theFace;
      this.myMc = theMc;
      this.myInitFunction = theInitFunction;
      this.myMoveFunction = theMoveFunction;
      this.myHitPoints = theHitPoints;
      this.mySpeed = theSpeed;
      this.myPowerLevel = thePowerLevel;
      this.myHitsToDaze = theHitsToDaze;
      this.myDazedShortened = theDazedShortened;
      this.myHitsToDazeHero = theHitsToDazeHero;
   }
   function moveMe()
   {
      this.myMoveFunction();
   }
}
