function initIt(Void)
{
   leave_btn.enabled = false;
   this.loading_mc.swapDepths(400);
   var _loc2_ = undefined;
   setDefFont(loading_mc.load_txt);
   oParams.oData = root.DataMng.getGameData(oParams.id);
   if(oParams.oData.as3 == "1")
   {
      container = attachMovie("gameForAS3_mc", "container", 235);
      utils.storages.CStaticStorage.setData("playing_as3_game", 1);
   }
   else
   {
      container = attachMovie("game_mc", "container", 235);
      container.swapDepths(leave_btn);
      utils.storages.CStaticStorage.setData("playing_as3_game", 0);
   }
   container.init();
   container.oParams = oParams;
   if(oParams.oOpponent != null)
   {
      container.setOpponentName(oParams.oOpponent.n);
      container.setOpponentAvatar(oParams.oOpponent.pr);
   }
   if(oParams.oData.ug == "1")
   {
      if(root.DataMng.getUGSettings(oParams.oData.name))
      {
         setUGSettings();
         return;
      }
      root.Comm.loadData("system", oParams.oData.name);
   }
   else
   {
      openGame();
   }
}
function setUGSettings()
{
   container.xUGData = root.DataMng.getUGSettings(oParams.oData.name);
   container.xUGLevel = oParams.data_xml;
   container.mcUGPopup = oParams.uggpopup_mc;
   container.sUGMode = oParams.ugmode;
   container.nUGId = oParams.ugid;
   CLogger.trace("game.as nUGId " + oParams.data_xml);
   openGame();
}
function openGame()
{
   container.setData(oParams.oData.xmlData);
   container.openGame();
}
function initialized(Void)
{
   this._parent.ready();
   container.onShowScreen();
   leave_btn.enabled = true;
   leave_btn.onRelease = function()
   {
      this._parent.container.clickOnLeaveGame();
   };
}
function showHelp(Void)
{
   this.attachMovie("help_mc", "help_mc", 500);
   setDefFont(help_mc.help_txt);
   setDefFont(help_mc.howto_txt);
   help_mc.howto_txt.text = root.MsgMng.getMsgById("howto_game");
}
function showPopup(Void)
{
   this.attachMovie("popup_mc", "popup_mc", 200);
   popup_mc._x = 400;
   popup_mc._y = 300;
   setDefFont(popup_mc._txt);
   popup_mc._txt.text = root.MsgMng.getMsgById("leave_game");
}
function setDefFont(__txt)
{
   var _loc1_ = __txt.getTextFormat();
   _loc1_.font = "DefFont_b";
   __txt.setTextFormat(_loc1_);
   __txt.setNewTextFormat(_loc1_);
   __txt.embedFonts = true;
   false;
}
function setLabelForMe(__btn, __txt, __state)
{
   setDefFont(__txt);
   switch(__btn)
   {
      case this.popup_mc.yes_btn:
         __txt.text = this.__yes_label;
         _fmt = __txt.getTextFormat();
         break;
      case this.popup_mc.no_btn:
         __txt.text = this.__no_label;
         _fmt = __txt.getTextFormat();
         break;
   }
   __txt.setTextFormat(_fmt);
   __txt._y = (__txt.height - 2 - __txt.textHeight) / 2;
   delete _fmt;
}
function parseAS3(__doc)
{
   container.parseAS3(__doc);
}
function getData(Void)
{
   return container.xmlData;
}
function setData(__data)
{
   container.xmlData = __data;
}
function getGrid(Void)
{
   return container.grid_mc;
}
function onContainerLoad(Void)
{
   container.onContainerLoad();
}
function setActive(__flag)
{
   container.setActive(__flag);
}
function updateBittyByte(__bb)
{
   container.bitty_mc.setData(__bb);
}
function onMapLoad()
{
   this._parent.onMapLoad();
}
function setMusicVolume(__n)
{
   container.music_mc.setVolume(__n);
}
function setSoundFXVolume(__n)
{
   container.setSoundFXVolume(__n);
}
utils.storages.CStaticStorage.setData("playing_game", true);
var root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var oParams;
var container;
var UGSettings;
var __yes_label = root.MsgMng.getMsgById("label_yes");
var __no_label = root.MsgMng.getMsgById("label_no");
_btn.useHandCursor = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == getBytesTotal())
   {
      this._parent.loaded();
      this.initIt();
      delete this.onEnterFrame;
   }
};
