stop();
var myRandomNum2 = random(567);
trace(myRandomNum2);
if(myRandomNum2 < 30)
{
   gotoAndPlay(292);
}
else
{
   gotoAndStop("away");
   play();
}
