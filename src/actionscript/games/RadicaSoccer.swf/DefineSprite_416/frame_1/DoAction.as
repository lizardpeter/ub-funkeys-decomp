stop();
if(_root.casScore > _root.henryScore)
{
   henryWin._visible = false;
   casWin._visible = true;
   mcWinner.gotoAndStop(1);
}
else if(_root.casScore < _root.henryScore)
{
   henryWin._visible = true;
   casWin._visible = false;
   mcWinner.gotoAndStop(2);
}
if(!_root.SysMsg)
{
   play();
}
