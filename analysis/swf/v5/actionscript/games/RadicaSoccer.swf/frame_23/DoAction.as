if(frameMc.getDepth != 88888)
{
   frameMc.swapDepths(88888);
}
if(!blnPracticeSave)
{
   backGround.backGround.cas._visible = true;
   kickLeft._visible = false;
   kickRight._visible = false;
   Cas._visible = false;
   countDown._visible = false;
   countDown5Sec._visible = false;
   kickLeft.defWidth = kickLeft._width;
   kickLeft.defHeight = kickLeft._height;
   kickLeft.defY = kickLeft._y;
}
else
{
   backGround.backGround.cas._visible = false;
   kickLeft._visible = false;
   countDown._visible = false;
   countDown5Sec._visible = false;
}
if(blnPracticeKick)
{
   skippractbut._visible = true;
   goal.golie._x = 10000;
   count = 1;
   while(count <= 3)
   {
      eval("blocker.blocker" + count)._x = 1000;
      count++;
   }
}
else if(blnPracticeSave)
{
   skippractbut._visible = true;
}
else
{
   skippractbut._visible = false;
}
_root.startNewLevel();
stop();
