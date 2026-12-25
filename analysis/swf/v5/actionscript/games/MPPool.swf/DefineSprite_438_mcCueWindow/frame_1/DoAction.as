winBack.useHandCursor = false;
cancel.onPress = function()
{
   this._parent.removeMovieClip();
};
b1.onPress = function()
{
   _root.vector.cue.InCue.gotoAndStop(1);
   this._parent.removeMovieClip();
};
b2.onPress = function()
{
   _root.vector.cue.InCue.gotoAndStop(2);
   this._parent.removeMovieClip();
};
b3.onPress = function()
{
   _root.vector.cue.InCue.gotoAndStop(3);
   this._parent.removeMovieClip();
};
b4.onPress = function()
{
   _root.vector.cue.InCue.gotoAndStop(4);
   this._parent.removeMovieClip();
};
