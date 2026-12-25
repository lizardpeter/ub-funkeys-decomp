function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   var i = 1;
   while(i < 3)
   {
      eval("mcFlag" + i).play();
      i++;
   }
   mcNeon1.play();
}
var bStop = true;
stopIt();
