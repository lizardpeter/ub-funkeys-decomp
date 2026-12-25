stop();
var myRandomNum = random(567);
trace(myRandomNum);
if(myRandomNum < 30)
{
   gotoAndPlay(150);
}
else
{
   gotoAndStop("landed");
   play();
}
