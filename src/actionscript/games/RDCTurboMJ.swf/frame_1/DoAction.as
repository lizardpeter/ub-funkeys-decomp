function initSinglePlayer() /*: 3 */
{
   this.attachMovie("MC_GamePlugin", "cGamePlugin", this.getNextHighestDepth(), {_x: -100});
   singleServer = new ua.bodrichenko.SingleServer(this);
   mahjongg.initSingle();
}
function intervalFunc()
{
   _global.setTimeout(this, "completeFunc", 1000);
}
function completeFunc()
{
   cGamePlugin.sendReadyToGame();
}
System.security.allowDomain("*");
this._lockroot = true;
this._focusrect = false;
var _bFirstGame = true;
var mahjongg = new ua.bodrichenko.Mahjongg(this);
var singleServer;
if(_parent == undefined && this._url != "file:///D|/arkone%202.0/RDCTurboMJ.swf")
{
   _visible = false;
   stop();
}
var _bFirstGame = true;
btMulti.onRelease = function()
{
   mahjongg.initMulti();
};
btSingle.onRelease = function()
{
};
var bModuleLoaded;
var cAPI;
g_fSetGameSize(800, 600);
g_fSetGameBackgroundColor("2A7EB2");
