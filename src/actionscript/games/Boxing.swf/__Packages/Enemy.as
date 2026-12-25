class Enemy
{
   function Enemy(theName, theFace, theMc, theMoveFunction, theInitFunction, theHitPoints, theSpeed, thePowerLevel, theHitsToDaze, theDazedShortened, theHitsToDazeHero) /*: 13 4 9 5 10 3 11 2 6 7 8 12 */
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
