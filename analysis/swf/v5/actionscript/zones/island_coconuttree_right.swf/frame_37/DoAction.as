shakeCnt++;
if(shakeCnt >= coconutsCnt)
{
   blnShaken = true;
}
if(this.mcCoconut._visible)
{
   catchCoconut();
}
else if(this.mcQuestItem._visible)
{
   catchQuestItem();
}
else if(mcPineapple._visible)
{
   catchPineapple();
}
gotoAndStop(2);
