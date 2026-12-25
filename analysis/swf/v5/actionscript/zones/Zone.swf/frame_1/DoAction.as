function initZone(Void)
{
   delete this.onEnterFrame;
   this.attachMovie("loading_mc","loading_mc",200);
   var _loc2_ = loading_mc.load_txt.getTextFormat();
   _loc2_.font = "DefFont_b";
   loading_mc.load_txt.setTextFormat(_loc2_);
   loading_mc.load_txt.setNewTextFormat(_loc2_);
   loading_mc.load_txt.embedFonts = true;
   this.attachMovie("zone","zone_mc",100);
   container = zone_mc;
   oParams.oZoneData = root.DataMng.getZoneData(oParams.to);
   container.oParams = oParams;
   if(oParams.oZoneData._xFullData == null)
   {
      root.Comm.loadData("system",!(oParams.to == "racer" || oParams.to == "stand") ? oParams.to : "racer");
   }
   if(oParams.from != null && (oParams.from == "racer" || oParams.from == "stand"))
   {
      introOver();
   }
   else
   {
      introStart();
   }
}
function introStart()
{
   var _loc4_;
   var _loc3_;
   if(oParams.to == "racer" || oParams.to == "stand")
   {
      _loc4_ = "speedracerintro.swf";
      _loc3_ = "racer_transition";
   }
   else if(oParams.to == "night" || oParams.to == "day")
   {
      _loc4_ = "transition_dream.swf";
   }
   else if(oParams.to == "realm" || oParams.from == "realm")
   {
      _loc4_ = "transition_realm.swf";
   }
   else
   {
      _loc4_ = "transition.swf";
      _loc3_ = "transition";
   }
   var _loc2_ = String(utils.storages.CStaticStorage.getData("PATH_ZONE")) + _loc4_;
   if(_loc2_ != null && _loc2_ != "")
   {
      if(_loc3_ != null)
      {
         this.attachMovie("soundfx_mc","transition_sfx",this.getNextHighestDepth());
         transition_sfx.init(_loc3_);
      }
      this.createEmptyMovieClip("transition_mc",300);
      transition_mc.createEmptyMovieClip("container_mc",1);
      transition_mc.container_mc.loadMovie(_loc2_);
   }
   else
   {
      introOver();
   }
}
function introOver()
{
   CLogger.trace("zone::introOver: " + oParams.to);
   loading_mc.load_txt.text = root.MsgMng.getMsgById("loading",[root.MsgMng.getMsgById("zn_" + oParams.to)]);
   if(transition_mc != null)
   {
      transition_mc._visible = false;
      transition_mc.removeMovieClip();
   }
   this.onEnterFrame = function()
   {
      if(this.oParams.oZoneData._xFullData != null)
      {
         this.container.setData(this.oParams.oZoneData._xFullData);
         delete this.onEnterFrame;
      }
   };
}
function initialized()
{
   loading_mc._visible = false;
   loading_mc.removeMovieClip();
   this._parent.ready();
   container.onShowScreen();
   _btn.onRelease = function()
   {
      this._parent.container.onMouseRelease(this._xmouse,this._ymouse);
   };
}
function getGrid(Void)
{
   return container.grid_mc;
}
function getGrid(Void)
{
   return container.grid_mc;
}
function setActive(__flag)
{
   container.setActive(__flag);
}
function onMapLoad(Void)
{
   this._parent.onMapLoad();
}
function updateBittyByte(__bb)
{
   container.updateBittyByte(__bb);
}
function setMusicVolume(__n)
{
   container.music_mc.setVolume(__n);
   if(__n == 0)
   {
      container.env_sfx.playSound(1000);
   }
   else
   {
      container.env_sfx.stopSound();
   }
}
function setSoundFXVolume(__n)
{
   if(__n == 0)
   {
      container.env_sfx.stopSound();
   }
   else if(root.User.getMusicVolume() == 0)
   {
      container.env_sfx.playSound(1000);
   }
   container.setSoundFXVolume(__n);
}
function setAnimationActiv(__bln)
{
   container.setAnimationActiv(__flag);
}
var root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
var oParams;
var container;
this._btn.useHandCursor = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == getBytesTotal())
   {
      this._parent.loaded();
      this.initZone();
   }
};
