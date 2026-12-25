function stopIt()
{
   if(intId != null)
   {
      clearInterval(intId);
   }
   intId = null;
   mcSnake.gotoAndStop(1);
}
function playIt()
{
   if(intId == null)
   {
      intId = setInterval(playSnake, 15000);
   }
   setTimeout(this, "playSnake", 4000);
}
function playSnake()
{
   mcSnake.gotoAndPlay(1);
}
stop();
var intId = null;
stopIt();
