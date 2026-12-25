function startSwitching(Void)
{
   synchronization();
   this.onEnterFrame = synchronization;
   this._visible = true;
   this.avatar1_mc._visible = true;
   this.avatar2_mc._visible = true;
   this._parent.container_mc._visible = false;
   this._parent.loadingAvatar(newAvatarURL);
   this._parent.container_mc._x = this._parent.container_mc._y = -1000;
   this.play();
}
function synchronization(Void)
{
   var _loc2_ = this._parent.container_mc._currentframe;
   if(_loc2_ > 1 || nPrevFrame == 1 && _loc2_ == 1)
   {
      this.avatar1_mc._mc.gotoAndStop(_loc2_);
      this.avatar2_mc._mc.gotoAndStop(_loc2_);
   }
   nPrevFrame = _loc2_;
}
function endSwitching(Void)
{
   this.onEnterFrame = null;
   this._parent.endSwitching();
}
stop();
this._visible = false;
var nPrevFrame = 1;
var nCnt;
var newAvatarURL = this._parent.newAvatarURL;
var oldAvatarURL = this._parent.oldAvatarURL;
if(newAvatarURL == null || newAvatarURL == "" || oldAvatarURL == newAvatarURL)
{
   endSwitching();
}
else
{
   this._visible = false;
   this.avatar1_mc.createEmptyMovieClip("_mc",1);
   this.avatar1_mc._visible = false;
   this.avatar1_mc._mc.loadMovie(oldAvatarURL);
   this.avatar2_mc.createEmptyMovieClip("_mc",1);
   this.avatar2_mc._visible = false;
   this.avatar2_mc._mc.loadMovie(newAvatarURL);
   this.nCnt = 0;
   this.onEnterFrame = function()
   {
      this._visible = false;
      if(this.avatar1_mc._mc.getBytesTotal() == this.avatar1_mc._mc.getBytesLoaded())
      {
         this.avatar1_mc._mc.gotoAndStop(1);
         if(this.avatar1_mc._mc._width == 0)
         {
            return undefined;
         }
      }
      if(this.avatar2_mc._mc.getBytesTotal() == this.avatar2_mc._mc.getBytesLoaded())
      {
         this.avatar2_mc._mc.gotoAndStop(1);
         if(this.avatar2_mc._mc._width == 0)
         {
            return undefined;
         }
      }
      this.nCnt = this.nCnt + 1;
      if(this.nCnt > 2)
      {
         startSwitching();
      }
   };
}
