function gamePause(__flag)
{
   game.MainRadica.getInstance().pauseGame(__flag);
}
MovieClip.prototype.tabEnabled = false;
Button.prototype.tabEnabled = false;
if(_parent)
{
   game.MainRadica.getInstance().onInitialize(this);
}
