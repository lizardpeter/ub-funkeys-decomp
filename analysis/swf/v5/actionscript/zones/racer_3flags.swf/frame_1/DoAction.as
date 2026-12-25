function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   var i = 1;
   while(i < 4)
   {
      eval("mcFlag" + i).play();
      i++;
   }
}
var bStop = true;
stopIt();
