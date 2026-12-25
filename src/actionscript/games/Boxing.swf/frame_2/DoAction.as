function initialize() /*: 6 */
{
   _nGameMode = Number(_parent.getGameMode());
   cGamePlugin = _parent.getGamePlugin();
   cGamePlugin.setStage(this);
   _sUserName = _parent.getUserName();
   _parent.setChatBubbleCrds({x: 120, y: 465}, {x: 680, y: 465});
   _sUserAvatar = this._parent.getUserAvatar().id;
   _sOpponentAvatar = this._parent.getOpponentAvatar().id;
   if(!isNaN(_nGameMode))
   {
      this.gotoAndStop("startFrame");
   }
   if(this._parent == undefined)
   {
      _root._visible = false;
   }
}
function setActive(bFlag)
{
}
function setPause(bFlag)
{
   if(bFlag)
   {
      clearClickBackground();
   }
   else
   {
      initClickBackground();
   }
}
function clickOnPlayAgain()
{
   mcWaitingForResponse._x = 0;
}
stop();
var path_s = this._parent == undefined ? "" : "games/";
System.security.allowDomain("*");
this._focusrect = false;
this.tabEnabled = false;
var _nGameMode;
var _sUserName;
var _bFirstGame = true;
var _nTimer = getTimer();
var _aIdFaces = ["000000A4", "000000B4", "000000C1"];
var _sUserAvatar;
var _sOpponentAvatar;
initialize();
