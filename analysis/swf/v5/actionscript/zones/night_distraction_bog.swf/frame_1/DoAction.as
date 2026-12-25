function setFish(theNum)
{
   fishCnt = theNum;
}
function getFish(Void)
{
   return fishCnt;
}
function playIt()
{
   mc_bubbles.gotoAndPlay(1);
}
function stopIt()
{
   mc_bubbles.gotoAndStop(1);
}
var bittyDirection = "right";
var fishCnt = random(3) + 5;
stopIt();
