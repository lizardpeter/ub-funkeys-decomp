function init(__type) /*: 4 3 */
{
   delete this.onEnterFrame;
   utils.storages.CStaticStorage.setData("IS_CRIB_CHAT", sType == "crib_chat");
   this.addLoadingScreen(__type);
   this.container = this.attachMovie("wrapper_mc", "container", 100);
   this.container.init();
   if(this.sId != null && this.sType == "crib_chat")
   {
      this.ChatPluginMng = this.createCribChatPlugin();
   }
   this.music_mc = this.attachMovie("music_mc", "music_mc", 777, {root: root_mc});
   this.music_mc.init(root_mc.DataMng.getMusicData("crib").url);
   this.setMusicVolume(root_mc.User.getMusicVolume());
   if(sType == "crib_v")
   {
      this.toolBar_mc._visible = false;
   }
}
function onInit()
{
   this.loading_mc._visible = false;
   this.loading_mc.removeMovieClip();
   this.toolBar_mc.setVisibleBtnAll(true);
   this.toolBar_mc._visible = true;
   this._parent.ready();
}
function reloadCrib()
{
   this.container.removeMovieClip();
   this.closeLoadCrib();
   this.init("reload");
}
function openLoadCrib(__label, __owner) /*: 6 4 5 */
{
   if(this.loadCrib_mc == null)
   {
      this.loadCrib_mc = this.attachMovie("loadCrib_mc", "loadCrib_mc", 7000, {sLabel: __label, owner_mc: __owner});
   }
   return loadCrib_mc;
}
function addLoadingScreen(__type)
{
   if(this.loading_mc == null)
   {
      this.attachMovie("loading_mc", "loading_mc", 200);
   }
   var _loc3_ = loading_mc.load_txt.getTextFormat();
   _loc3_.font = "DefFont_b";
   loading_mc.load_txt.setTextFormat(_loc3_);
   loading_mc.load_txt.setNewTextFormat(_loc3_);
   loading_mc.load_txt.embedFonts = true;
   var _loc2_ = this.root_mc.MsgMng.getMsgById("welcome_crib");
   if(sType == "crib_v")
   {
      _loc2_ = this.root_mc.MsgMng.getMsgById("welcome_friend_crib");
   }
   else if(sType == "crib_chat")
   {
      _loc2_ = this.root_mc.MsgMng.getMsgById("welcome_crib_chat");
   }
   if(__type == "reload")
   {
      _loc2_ = this.root_mc.MsgMng.getMsgById("welcome_friend_crib");
   }
   if(__type == "load_room")
   {
      _loc2_ = this.root_mc.MsgMng.getMsgById("crib_loading_room");
   }
   this.loading_mc.load_txt.text = _loc2_;
}
function closeLoadCrib()
{
   this.loadCrib_mc.removeMovieClip();
   this.loadCrib_mc = null;
}
function setVisible(__bln)
{
   this._visible = __bln;
}
function getActiveRoom()
{
   return this.container.getActiveRoom();
}
function createCribChatPlugin()
{
   this.chatStatus = this.toolBar_mc.chatMng_mc.getStatus();
   this.toolBar_mc.chatMng_mc.setStatus(3);
   if(this.ChatPluginMng == null)
   {
      this.ChatPluginMng = new CChatPluginMng(this, "0", this.sId, this.container.room_arr);
   }
   utils.storages.CStaticStorage.setData("IS_CRIB_CHAT", true);
   this.container.setChatPlugin(this.ChatPluginMng);
   return this.ChatPluginMng;
}
function deleteCribChatPlugin()
{
   this.ChatPluginMng.onLeaveRoom();
   this.ChatPluginMng.removePlugin();
   var _loc2_ = delete this.ChatPluginMng;
   utils.storages.CStaticStorage.setData("IS_CRIB_CHAT", false);
   this.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
}
function updateBittyByte(__bb)
{
   this.container.updateBittyByte(__bb, "setData");
}
function updateDirtLevel(__newLevel)
{
   this.container.updateBittyByte(__newLevel, "updateDirtLevel");
}
function setFamiliar(__fam)
{
   this.container.updateBittyByte(__fam, "setFamiliar");
}
function setMood(__mood)
{
   this.container.updateBittyByte(__mood, "setMood");
}
function dispatchRightClick(Void)
{
   this.container.room_mc.dispatchRightClick();
}
function setActive(__flag)
{
   this.isActive = __flag;
   if(__flag)
   {
      music_mc.startMusic();
   }
   else
   {
      music_mc.setVolume(0);
   }
   this.getActiveRoom().setActive(__flag);
   if(this.checkSetActiveRoom(__flag))
   {
      this.setAnimationActiv(false);
   }
}
function setAnimationActiv(__bln)
{
   if(__bln)
   {
      music_mc.startMusic();
   }
   else
   {
      music_mc.setVolume(0);
   }
   container.setAnimationActiv(__flag);
}
function checkSetActiveRoom(__bln)
{
   var _loc2_ = this.root_mc.popupMng_mc.getPopupByType("ug_game");
   _loc2_.content_mc.code_mc.playBgMusic(__bln);
   return __bln && _loc2_ != null;
}
function setMusicVolume(__n)
{
   music_mc.setVolume(__n);
}
function setSoundFXVolume(__n)
{
}
this._btn.useHandCursor = false;
var root_mc = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var oParams;
var container;
var loadCrib_mc;
var ChatPluginMng;
var room_type;
var screen = this._parent;
var sId = screen.sId;
var sType = screen.type;
var toolBar_mc = sType == "crib_v" ? this.attachMovie("cribToolBar_mc", "toolBar_mc", 5000, {_visible: false}) : this.root_mc.toolBar_mc;
var creationRoomsCnt_num = 0;
var ready4chat = false;
var chatStatus = 0;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == getBytesTotal())
   {
      this._parent.loaded();
      this.init();
   }
};
