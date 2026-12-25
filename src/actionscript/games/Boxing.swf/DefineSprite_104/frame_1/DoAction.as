function onClickPlayGame()
{
   _parent.level = 0;
   play();
}
function onClickTraining()
{
   _parent.level = -1;
   play();
}
stop();
if(_parent._nGameMode == 1)
{
   btnTraining._visible = false;
   btnPlayGame._y -= 40;
}
btnPlayGame.onRelease = mx.utils.Delegate.create(this, onClickPlayGame);
btnTraining.onRelease = mx.utils.Delegate.create(this, onClickTraining);
btnPlayGame.onRollOver = btnTraining.onRollOver = mx.utils.Delegate.create(_parent, _parent.playRollOverSound);
