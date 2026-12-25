function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   for(var i = 1; i < 3; i++)
   {
      eval("mcFlag" + i).play();
   }
   mcNeon1.play();
}
var bStop = true;
stopIt();
