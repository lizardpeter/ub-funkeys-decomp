function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   for(var i = 1; i < 3; i++)
   {
      eval("mcNeon" + i).play();
   }
}
var bStop = true;
stopIt();
