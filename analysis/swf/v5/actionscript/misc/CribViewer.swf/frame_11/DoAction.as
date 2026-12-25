function clickOnLeaveGame()
{
   clickOnYes();
}
function clickOnYes()
{
   this.popup_mc._visible = false;
   this._parent.type = "crib_v";
   var _loc3_ = this._parent._parent.getScreenByName("station_mc");
   _global.setTimeout(this._parent._parent,"closeScreen",10,this._parent);
   _global.setTimeout(_loc3_.container.container,"bittyLeaveCrib",1000);
   root.toolBar_mc.gotoAndStop(1);
   utils.storages.CStaticStorage.setData("IS_VIEWER",false);
}
function clickOnNo()
{
   this.popup_mc._visible = false;
   this.popup_mc.swapDepths(50);
}
function setCribName(Void)
{
   var _loc1_ = XMLNode(utils.storages.CStaticStorage.getData("WIEWER_CRIB_XML"));
   name = "";
   if(_loc1_.attributes.crib_name == null)
   {
      if(_loc1_.attributes.name != null)
      {
         name = _loc1_.attributes.name;
      }
   }
   else
   {
      name = _loc1_.attributes.crib_name;
   }
   showMessage(name);
}
function showMessage(mes)
{
   if(mes == "")
   {
      mes = name;
   }
   mes = unescape(mes.toUpperCase());
   this.msg_txt.text = mes;
   this.msg1_txt.text = mes;
}
function openMenu()
{
   if(this.menu_mc == null)
   {
      this.attachMovie("menu_mc","menu_mc",100);
      root.popupMng_mc.popupSfx_mc.playSound(1);
   }
}
function closeMenu(Void)
{
   this.menu_mc.removeMovieClip();
   delete this.menu_mc;
}
function openLoadCrib(__mode)
{
   this.sCribOpenMode = __mode;
   var _loc2_;
   if(this.sCribOpenMode == "friends")
   {
      _loc2_ = "input";
      root.popupMng_mc.popupSfx_mc.playSound(1);
   }
   else
   {
      if(this.sCribOpenMode != "random")
      {
         return undefined;
      }
      _loc2_ = "wait";
      this.getRandomCrib();
   }
   if(this.loadCrib_mc == null)
   {
      this.attachMovie("loadCrib_mc","loadCrib_mc",200,{sLabel:_loc2_});
      this.loadCrib_mc._x = 400;
      this.loadCrib_mc._y = 300;
   }
   else
   {
      this.loadCrib_mc.gotoAndStop(_loc2_);
   }
}
function closeLoadCrib(__label)
{
   this.loadCrib_mc.removeMovieClip();
   delete this.loadCrib_mc;
}
function getRandomCrib(Void)
{
   this.nameCrib = "";
   root.Comm.sendLoadCrib("");
}
function getFriendsCrib(__name)
{
   if(__name == undefined || __name == "")
   {
      root.popupMng_mc.openPopup("small",this.root.MsgMng.getMsgById("station_m_name"),5);
      return undefined;
   }
   this.nameCrib = __name;
   root.Comm.sendLoadCrib(this.nameCrib);
   this.loadCrib_mc.sLabel = "wait";
   this.loadCrib_mc.gotoAndStop("wait");
}
function correctOpenCrib(Void)
{
   this.closeLoadCrib();
   this.closeMenu();
   this.mcLivingRoom.clearRoom();
   this.gotoAndPlay(5);
}
function errorOpenCrib(Void)
{
   this.closeLoadCrib();
}
stop();
var root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
var scren_mng = this._parent._parent;
var name = "";
var _fmt = this.msg_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.msg_txt.setTextFormat(_fmt);
this.msg_txt.setNewTextFormat(_fmt);
this.msg_txt.embedFonts = true;
delete _fmt;
setCribName();
this.showRoom("mcLivingRoom");
