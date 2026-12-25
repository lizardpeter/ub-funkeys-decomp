if(this._parent == null)
{
   game_mc._visible = false;
   stop();
}
var fishingcast_sfx = this.attachMovie("soundfx_mc", "fishingcast_sfx", this.getNextHighestDepth());
var fishingcatch_sfx = this.attachMovie("soundfx_mc", "fishingcatch_sfx", this.getNextHighestDepth());
this.fishingcast_sfx.bStartAfterLoading = true;
this.fishingcast_sfx.init("fish_cast");
this.fishingcatch_sfx.init("fish_catch");
