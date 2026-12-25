class SkateMove
{
   var myMoveList;
   var myName;
   var myPointValue;
   var myRequiredLevel;
   var myRequiredState;
   function SkateMove(theName, theMoveList, thePointValue, theRequiredState, theRequiredLevel)
   {
      this.myName = theName;
      this.myMoveList = theMoveList;
      this.myPointValue = thePointValue;
      this.myRequiredState = theRequiredState;
      this.myRequiredLevel = theRequiredLevel;
   }
}
