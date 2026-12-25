class EnemyAction
{
   var myAction;
   var myChance;
   var myLikelyhood;
   var myOkArray;
   function EnemyAction(theAction, theLikelyhood, AState1, AState2, AState3)
   {
      this.myAction = theAction;
      this.myChance = this.myLikelyhood = theLikelyhood;
      this.myOkArray = new Array();
      if(AState1 != undefined)
      {
         this.myOkArray[AState1] = 1;
      }
      if(AState2 != undefined)
      {
         this.myOkArray[AState2] = 1;
      }
      if(AState3 != undefined)
      {
         this.myOkArray[AState3] = 1;
      }
   }
}
