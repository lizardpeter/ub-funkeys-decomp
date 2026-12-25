stop();
clearInterval(interval);
this.createEmptyMovieClip("waiter",999);
waiter.wait = _root.delayForHenry;
waiter.onEnterFrame = function()
{
   this.wait = this.wait - 1;
   if(this.wait <= 0)
   {
      removeMovieClip(_root.powerMover);
      _root.mcPower.gotoAndStop(1);
      _root.doKickActionTesting();
      _root.gameField.ball.ball.play();
      this._parent.play();
      removeMovieClip(this);
   }
};
