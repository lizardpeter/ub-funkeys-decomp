this._visible = false;
_root.whistleSound.start();
if(!_root.blnPracticeSave)
{
   _root.action = "posKicker";
}
else
{
   _root.action = "shotOn";
}
_root.moveInterval = setInterval(_root, "FonEnterFrame", _root.moveDuration);
