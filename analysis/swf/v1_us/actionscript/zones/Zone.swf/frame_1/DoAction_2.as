function introLoaded()
{
   this._parent.loaded();
}
function introOver()
{
   this.transition_mc._visible = false;
   this.transition_mc.removeMovieClip();
   this._parent.showLoadMessage(this.load_txt,"loading",["zn_" + this.sId]);
   setTimeout(this,"gotoAndStop",50,"init");
}
var FLV_PATH = utils.storages.CStaticStorage.getData("PATH_ZONE").toString() + "transition.swf";
if(FLV_PATH != undefined && FLV_PATH != "")
{
   this.attachMovie("soundfx_mc","transition_sfx",this.getNextHighestDepth());
   this.transition_sfx.init("transition");
   this.createEmptyMovieClip("transition_mc",100099);
   this.transition_mc.createEmptyMovieClip("container_mc",100);
   this.transition_mc.container_mc.loadMovie(FLV_PATH);
   this.transition_mc.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal() && this.container_mc._width > 0)
      {
         this._parent.introLoaded();
         this.onEnterFrame = null;
      }
   };
}
else
{
   introOver();
}
