function getRandomValue(max)
{
   Result = random(max);
   return Result;
}
_parent.gameStart();
if(_parent == undefined)
{
   this.gotoAndStop(2);
}
myOwnTraceThing = "Got HERE";
num_points = 0;
gameTotalTime = 120;
gameOverBlocker._x = 5000;
txtLevel = _parent.getMessage("level");
if(txtLevel == undefined)
{
   textLevel = "LEVEL";
}
