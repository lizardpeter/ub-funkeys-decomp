stop();
trace("this reset button: " + resetButton);
resetButton.onRelease = function()
{
   trace("WTF?");
   trace("press");
   _parent.resetWindow._x = -1000;
   _parent.takeLife("Resetting the round");
};
