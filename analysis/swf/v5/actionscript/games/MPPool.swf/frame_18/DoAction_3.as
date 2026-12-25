function setTableStyle(numTable)
{
   nNumFrameTable = Number(numTable);
   _root.table.gotoAndStop(nNumFrameTable);
}
function setTableColor(numTable)
{
   nNumFrameColor = Number(numTable);
   _root.CTable.gotoAndStop(nNumFrameColor);
}
function setCueStyle(numCue)
{
   nNumFrameCue = Number(numCue);
   _root.vector.cue.InCue.gotoAndStop(nNumFrameCue);
}
function setGameMode(__sName)
{
   trace("setGameMode:" + _global.g_User.userName + "  " + __sName);
   if(__sName == undefined || __sName == "")
   {
      return undefined;
   }
   sGameMode = __sName.toLowerCase();
   this.player0_mc._visible = true;
   this.player1_mc._visible = true;
   if(sGameMode == "multi")
   {
      this.player0_mc.scores_array = new Array();
      this.player1_mc.scores_array = new Array();
   }
   else
   {
      this.offerDraw_btn._visible = false;
      this.resign_btn._visible = false;
   }
}
function setGameType(__sName)
{
   trace("setGameType:" + _global.g_User.userName + "  " + __sName);
   if(__sName == undefined || __sName == "")
   {
      return undefined;
   }
   sGameType = __sName.toLowerCase();
   this.gameType_txt.text = __sName;
   if(sGameType.toLowerCase() == "practice")
   {
      nGameType = 0;
   }
   else
   {
      nGameType = 1;
   }
}
function switchSound()
{
   trace("switchSound:");
   nSoundsVolume = nSoundsVolume != 0 ? 0 : 100;
   globalSound_sound.setVolume(nSoundsVolume);
   if(nSoundsVolume == 0)
   {
      gameSettings_mc.popup_mc.sound_txt.text = "Sound On";
   }
   else
   {
      gameSettings_mc.popup_mc.sound_txt.text = "Sound Off";
   }
}
function selectLogo(__id)
{
   trace("selectLogo:" + __id);
   if(__id == undefined || __id == 0)
   {
      return undefined;
   }
   oPlayer.setLogo(__id);
}
function selectSideKick(__id)
{
   trace("selectSideKick:" + __id);
   if(__id == undefined || __id == "")
   {
      return undefined;
   }
   var _loc1_ = getSideKickByName(__id);
   if(_loc1_ != undefined)
   {
      oPlayer.setSideKick(_loc1_.name,_loc1_.type);
   }
}
function SaveChangeAvatar(__id)
{
   trace("SaveChangeAvatar:" + __id);
   var _loc2_ = "<objects><object name=\"user\"><uoupdateprofile userid=\"" + _global.g_User.userId + "\" firstname=\"" + _global.g_User.firstname + "\" lastname=\"" + _global.g_User.loginname + "\" showlocation=\"" + _global.g_User.showlocation + "\" location=\"" + _global.g_User.location + "\" avatarid=\"" + __id + "\" sexid=\"" + _global.g_User.sexid + "\"/></object></objects>";
   sending_lc.sendMsg(_loc2_,"send2server");
}
function UpdateSidekick(__id)
{
   if(isPractice)
   {
      return undefined;
   }
   trace("SaveChangeSidekick:" + __id);
   var _loc2_ = "<updatesidekick userid=\"" + _global.g_User.userId + "\" sidekick=\"" + __id + "\" />";
   sendToGE(new XML(_loc2_));
}
strVersion = "v 1.0";
var gameWidth = 800;
var gameHeight = 600;
var nSoundsVolume = 100;
var gameTypes_array = new Array("Practice","VS Computer");
var gameModes_array = new Array("single","multi");
var tableStyles_array = new Array(1,2,3);
var cueStyles_array = new Array(1,2,3,4);
var timesPerShot_array = new Array(60,120,180);
var ranking_array = new Array("No","Yes");
var nStartScore;
var sGameMode;
var sGameType;
var nGameType;
var nTimePerShot;
var nNumFrameCue;
var nNumFrameTable;
var bRanking = true;
var sBoardStyle;
nShootGuide = 0;
