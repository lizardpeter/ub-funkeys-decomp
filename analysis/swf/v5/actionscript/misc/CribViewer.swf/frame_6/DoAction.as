function initRooms()
{
   var _loc1_ = 0;
   while(_loc1_ < arrRooms.length)
   {
      arrRooms[_loc1_].setVisible(false);
      arrRooms[_loc1_].setData();
      _loc1_ = _loc1_ + 1;
   }
}
function showRoom(room)
{
   if(room == undefined || room == "")
   {
      return undefined;
   }
   var _loc2_ = 0;
   while(_loc2_ < arrRooms.length)
   {
      arrRooms[_loc2_].setVisible(arrRooms[_loc2_] == this[room]);
      _loc2_ = _loc2_ + 1;
   }
}
stop();
back_btn.useHandCursor = false;
CLogger.trace(this.load_txt);
var _fmt = this.load_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.load_txt.setTextFormat(_fmt);
this.load_txt.setNewTextFormat(_fmt);
this.load_txt.embedFonts = true;
this._parent.showLoadMessage(load_txt,"welcome_friend_crib");
utils.storages.CStaticStorage.setData("IS_VIEWER",true);
var arrRooms = new Array(mcLivingRoom,mcTrophyRoom,mcGarageRoom);
_global.setTimeout(this,"initRooms",100);
_global.setTimeout(this,"gotoAndStop",3000,"ready");
