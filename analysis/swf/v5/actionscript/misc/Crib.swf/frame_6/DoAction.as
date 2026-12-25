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
function getActiveRoom()
{
   var _loc1_ = 0;
   while(_loc1_ < arrRooms.length)
   {
      if(arrRooms[_loc1_]._visible == true)
      {
         return arrRooms[_loc1_];
      }
      _loc1_ = _loc1_ + 1;
   }
}
function getRooms()
{
   return arrRooms;
}
function updateBittyByte(__bb)
{
   this.mcLivingRoom.bitty_mc.setData(__bb);
   this.mcGameRoom.bitty_mc.setData(__bb);
   this.mcTrophyRoom.bitty_mc.setData(__bb);
}
function dispatchRightClick(Void)
{
   if(this.mcLivingRoom._visible && this.mcLivingRoom != null)
   {
      this.mcLivingRoom.dispatchRightClick();
   }
}
function setActive(__flag)
{
   this.getActiveRoom().setActive(__flag);
}
stop();
var arrRooms = new Array(mcLivingRoom,mcTrophyRoom,mcGameRoom);
this.mcLivingRoom.setVisible(false);
this.mcGameRoom.setVisible(false);
this.mcTrophyRoom.setVisible(false);
this.mcLivingRoom.setData();
this.mcGameRoom.setData();
this.mcTrophyRoom.setData();
var objDataSet;
objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
this.attachMovie("music_mc","music_mc",100);
var music = this.objDataSet.getMusicData("crib");
this.music_mc.root = this._parent.root;
if(music != undefined)
{
   this.music_mc.init(music.url);
}
if(this._parent != undefined)
{
   setTimeout(this,"gotoAndStop",2000,"ready");
}
this.container = this.mcLivingRoom;
