var timeoutId = setTimeout(nextButton, "onRelease", 2000);
btn.useHandCursor = false;
var Listener = {};
var parent = this;
Listener.onKeyDown = function()
{
   if(Key.getCode() == 13)
   {
      clearTimeout(parent.timeoutId);
      Key.removeListener(Listener);
      parent.nextButton.onRelease();
   }
};
Key.addListener(Listener);
