stop();
_root.initMovement(true);
_root.matrixPause1 = true;
_root.gameField.ball._visible = true;
_root.backGround.ball._visible = false;
_root.Net._visible = true;
_root.goalBar._visible = true;
_root.back._visible = true;
_root.Cas._visible = true;
if(_root.Cas.nDirection.toString() == "0")
{
   _root.Cas._x = _root.Cas.nXPos;
}
else
{
   _root.Cas._x = _root.Cas.nXPos;
}
goalAnimate._visible = false;
_root.moveInterval = setInterval(_root, "FonEnterFrame", _root.moveDuration);
