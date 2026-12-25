function init()
{
   root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
   item = this._parent;
   owner = item.owner;
   crib_mc = this._parent._parent;
   bitty_mc = crib_mc.bitty_mc;
   spotCoordX = 71;
   spotCoordY = 71;
   lockMe = false;
   wrongReason = 0;
   _mc.stop();
   this.soundfx_mc = this.attachMovie("soundfx_mc","teleport_sfx",this.getNextHighestDepth());
   this.soundfx_mc.init("Transport",false);
   this._parent._parent.addSFXSound(this.soundfx_mc);
}
function putIt(Void)
{
   findSpotNode();
}
function dragIt(_phantom)
{
   this._visible = false;
}
function stopDragIt()
{
   this._visible = true;
   findSpotNode();
}
function clickOnIt(resievedXML)
{
   if(lockMe)
   {
      return undefined;
   }
   activeFunkeyNum = null;
   var _loc7_ = 0;
   var _loc4_;
   var _loc5_;
   var _loc3_;
   var _loc2_;
   if(!resievedXML)
   {
      sendItemClicked(this.item.cnt.toString(),this.owner.room_screen_id);
      this.bitty_mc = owner.bitty_mc;
   }
   else
   {
      _loc7_ = 1;
      _loc4_ = resievedXML.attributes.id;
      _loc5_ = resievedXML.attributes.s;
      _loc3_ = this.owner.ChatPluginMng.aPlayers.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(_loc4_ == this.owner.ChatPluginMng.aPlayers[_loc2_].id)
         {
            this.bitty_mc = this.owner.ChatPluginMng.aScreens[_loc5_][this.owner.ChatPluginMng.aPlayers[_loc2_].avatar];
            activeFunkeyNum = _loc2_;
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   findSpotNode();
   var _loc6_ = spotNode;
   if(_loc6_.x == this.bitty_mc.node.x && _loc6_.y == this.bitty_mc.node.y)
   {
      this.startTeleport(_loc7_,this.bitty_mc);
   }
   else if(this.owner.grid_mc.isNodeFree(_loc6_))
   {
      this.bitty_mc.walkToNode(_loc6_);
      this.bitty_mc.addEvent({node:_loc6_,owner:this,method:"startTeleport",arg:[_loc7_,this.bitty_mc]});
   }
}
function findSpotNode()
{
   var _loc2_ = {x:spotCoordX,y:spotCoordY};
   this.localToGlobal(_loc2_);
   spotNode = this.owner.grid_mc.getNodeAtCrd(_loc2_);
}
function findTeleportByCnt(_roomId, teleportCnt)
{
   var _loc5_ = null;
   var _loc2_ = owner._parent.mcLivingRoom.getItemUnique(item.id);
   var _loc4_ = owner._parent.mcGarageRoom.getItemUnique(item.id);
   var _loc3_ = 0;
   while(_loc3_ < _loc4_.length)
   {
      _loc2_.push(_loc4_[_loc3_]);
      _loc3_ = _loc3_ + 1;
   }
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      if(_loc2_[_loc1_].cnt.toString() == teleportCnt && _loc2_[_loc1_]._parent.room_screen_id == _roomId)
      {
         _loc5_ = _loc2_[_loc1_];
         break;
      }
      _loc1_ = _loc1_ + 1;
   }
   return _loc5_;
}
function serverSaidStartTeleport(resievedXML)
{
   var _loc3_ = resievedXML.firstChild;
   var _loc2_ = _loc3_.attributes.nr;
   var _loc4_ = _loc3_.attributes.nt;
   CLogger.trace("TELEPORT :: serverSaidStartTeleport: " + _loc4_ + " | " + _loc2_);
   if(_loc2_ == "0" || _loc2_ == "undefined")
   {
      newTeleport = null;
      return undefined;
   }
   newTeleport = findTeleportByCnt(_loc2_,_loc4_);
   this.owner.grid_mc.setNodeBusy(newTeleport.container_mc.spotNode);
}
function startTeleport(_arg, __bitty)
{
   _mc.gotoAndStop(2);
   lockMe = true;
   this.bitty_mc = __bitty;
   this.bitty_mc.rotate("left_down");
   this.bitty_mc.setGuided(false);
   this.bitty_mc.setActive(false);
   if(_arg != 1)
   {
      newTeleport = checkValidTeleportation();
      sendStartTeleport(this.item.cnt.toString(),this.owner.room_screen_id,newTeleport._parent.room_screen_id,newTeleport.cnt.toString());
   }
   if(newTeleport && _arg == 0)
   {
      this.owner.grid_mc.setNodeBusy(newTeleport.container_mc.spotNode);
   }
   this.onEnterFrame = mx.utils.Delegate.create(this,animationMonitor);
}
function animationMonitor()
{
   if(this._mc.portal_mc.anim_mc._currentframe == 36)
   {
      teleport_sfx.playSound(1);
   }
   if(this._mc.portal_mc.anim_mc._currentframe == 93)
   {
      this._mc.gotoAndStop(1);
      if(newTeleport == null)
      {
         wrongTeleport();
      }
      else
      {
         teleportFunkey();
      }
      this.onEnterFrame = null;
   }
}
function checkValidTeleportation()
{
   if(this.owner.sType == "crib_chat")
   {
      wrongReason = 3;
      return null;
   }
   var _loc2_ = owner._parent.mcLivingRoom.getItemUnique(item.id);
   var _loc6_ = owner._parent.mcGarageRoom.getItemUnique(item.id);
   var _loc4_ = 0;
   while(_loc4_ < _loc6_.length)
   {
      _loc2_.push(_loc6_[_loc4_]);
      _loc4_ = _loc4_ + 1;
   }
   var _loc8_;
   if(_loc2_.length <= 1)
   {
      wrongReason = 1;
      return null;
   }
   _loc4_ = 0;
   while(_loc4_ < _loc2_.length)
   {
      if(this.item == _loc2_[_loc4_])
      {
         _loc2_.splice(_loc4_,1);
      }
      _loc4_ = _loc4_ + 1;
   }
   var _loc7_ = _loc2_.length;
   var _loc3_ = _loc7_ - 1;
   var _loc5_;
   while(_loc3_ >= 0)
   {
      _loc5_ = _loc2_[_loc3_].owner.grid_mc.isNodeFree(_loc2_[_loc3_].container_mc.spotNode);
      if(!_loc5_)
      {
         _loc2_.splice(_loc3_,1);
      }
      _loc3_ = _loc3_ - 1;
   }
   CLogger.trace("TELEPORT :: teleportsExisting.length " + _loc2_.length);
   if(_loc2_.length == 0)
   {
      wrongReason = 2;
      return null;
   }
   var _loc9_;
   if(_loc2_.length == 1)
   {
      _loc8_ = _loc2_[0];
   }
   else
   {
      _loc9_ = random(_loc2_.length);
      _loc8_ = _loc2_[_loc9_];
   }
   return _loc8_;
}
function wrongTeleport()
{
   _mc.gotoAndStop(1);
   lockMe = false;
   this.bitty_mc.setGuided(true);
   this.bitty_mc.setActive(true);
   var _loc2_ = "";
   switch(wrongReason)
   {
      case 0:
         return undefined;
      case 1:
         _loc2_ = "trunk_70019_needsecond";
         wrongReason = 0;
         break;
      case 2:
         _loc2_ = "trunk_70019_blocked";
         wrongReason = 0;
         break;
      case 3:
         _loc2_ = "trunk_70019_guest";
         wrongReason = 0;
   }
   root.toolBar_mc.showMessage(root.MsgMng.getMsgById(_loc2_));
}
function teleportFunkey()
{
   bitty_mc.halo_mc._visible = false;
   bitty_mc.container_mc.gotoAndStop("disappear");
   _global.setTimeout(this,"moveFunkey",2500);
}
function checkFunkeyOnTeleport(__tel)
{
   var _loc5_ = true;
   var _loc6_ = this.owner.ChatPluginMng.aPlayers.length;
   var _loc4_ = __tel.container_mc.spotNode;
   var _loc7_ = __tel._parent.room_screen_id;
   var _loc3_;
   var _loc2_ = 0;
   while(_loc2_ < _loc6_)
   {
      _loc3_ = this.owner.ChatPluginMng.aScreens[_loc7_][this.owner.ChatPluginMng.aPlayers[_loc2_].avatar].node;
      if(_loc3_.x == _loc4_.x && _loc3_.y == _loc4_.y)
      {
         _loc5_ = false;
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   return _loc5_;
}
function activateFunkey(_bitty)
{
   _bitty.setGuided(true);
   _bitty.setActive(true);
   _bitty.halo_mc._visible = true;
   if(this.bitty_mc != _bitty)
   {
      this.bitty_mc = _bitty;
   }
}
function deActivateFunkey(_bitty)
{
   _bitty.setGuided(false);
   _bitty.setActive(false);
   _bitty.halo_mc._visible = false;
}
function moveFunkey()
{
   lockMe = false;
   _global.setTimeout(this,"activateFunkey",2200,this.bitty_mc);
   CLogger.trace("TELEPORT :: isTelepClear  " + checkFunkeyOnTeleport(newTeleport));
   if(!checkFunkeyOnTeleport(newTeleport))
   {
      bitty_mc.container_mc.gotoAndStop("appear");
      deActivateFunkey(bitty_mc);
      return undefined;
   }
   var _loc3_;
   if(newTeleport._parent._name != this.owner._name)
   {
      showAnotherRoom(newTeleport._parent._name);
   }
   else
   {
      _loc3_ = {x:bitty_mc.node.x,y:bitty_mc.node.y};
      this.owner.grid_mc.moveToNode(bitty_mc,newTeleport.container_mc.spotNode);
      deActivateFunkey(bitty_mc);
      this.owner.grid_mc.setNodeFree(_loc3_);
      CLogger.trace("TELEPORT :: isNodeFree " + this.owner.grid_mc.isNodeFree(_loc3_));
      bitty_mc.container_mc.gotoAndStop("appear");
   }
}
function showAnotherRoom(roomName)
{
   var _loc3_;
   moveFunkeyToDoor(roomName);
   if(this.bitty_mc == owner.bitty_mc)
   {
      owner._parent.showRoom(roomName);
   }
   var _loc4_;
   if(this.bitty_mc == owner.bitty_mc)
   {
      _loc3_ = newTeleport._parent.bitty_mc;
   }
   else
   {
      bitty_mc._visible = false;
      _loc4_ = newTeleport._parent.room_screen_id;
      _loc3_ = this.owner.ChatPluginMng.aScreens[_loc4_][this.owner.ChatPluginMng.aPlayers[activeFunkeyNum].avatar];
      _loc3_._visible = true;
   }
   newTeleport._parent.grid_mc.moveToNode(_loc3_,newTeleport.container_mc.spotNode);
   deActivateFunkey(_loc3_);
   _loc3_.container_mc.gotoAndStop("appear");
   _loc3_.halo_mc._visible = false;
   _global.setTimeout(this,"activateFunkey",2200,_loc3_);
}
function moveFunkeyToDoor(newRoomName)
{
   var _loc5_;
   if(newRoomName == "mcLivingRoom")
   {
      _loc5_ = "enter";
   }
   if(newRoomName == "mcGarageRoom")
   {
      _loc5_ = "garage";
   }
   var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(this.owner.xmlDoors,"door",true);
   var _loc9_;
   var _loc8_;
   var _loc2_ = 0;
   var _loc4_;
   while(_loc2_ < _loc3_.length)
   {
      _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"name","");
      if(_loc4_ == _loc5_)
      {
         _loc9_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"x",0);
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"y",0);
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   var _loc6_ = {x:bitty_mc.node.x,y:bitty_mc.node.y};
   this.owner.grid_mc.moveToNode(bitty_mc,{x:_loc9_,y:_loc8_});
   this.owner.grid_mc.setNodeFree(_loc6_);
   this.owner.grid_mc.setNodeFree(this.bitty_mc.node);
   bitty_mc.container_mc.gotoAndStop("stop");
}
function sendItemClicked(__ord, __sid)
{
   if(__ord == null)
   {
      return undefined;
   }
   var _loc3_ = new XML();
   var _loc2_ = _loc3_.createElement("ia");
   _loc2_.attributes.o = __ord;
   _loc2_.attributes.s = __sid;
   _loc2_.attributes.id = this.root.ArkOne.getUser().userId;
   _loc2_.attributes.a = "clickOnIt";
   _loc3_.appendChild(_loc2_);
   this.owner.ChatPluginMng.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.owner.ChatPluginMng.room_type);
}
function sendStartTeleport(__ord, __sid, _newRoom, _newTel)
{
   CLogger.trace("TELEPORT :: sendStartTeleport: " + _newTel + " | " + _newRoom);
   if(__ord == null)
   {
      return undefined;
   }
   var _loc3_ = new XML();
   var _loc2_ = _loc3_.createElement("ia");
   _loc2_.attributes.o = __ord;
   _loc2_.attributes.s = __sid;
   _loc2_.attributes.id = this.root.ArkOne.getUser().userId;
   _loc2_.attributes.a = "serverSaidStartTeleport";
   var _loc4_ = _loc3_.createElement("in");
   _loc4_.attributes.nr = !_newRoom ? "0" : _newRoom;
   _loc4_.attributes.nt = !_newTel ? "0" : _newTel;
   _loc2_.appendChild(_loc4_);
   _loc3_.appendChild(_loc2_);
   this.owner.ChatPluginMng.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.owner.ChatPluginMng.room_type);
}
stop();
var rid = "70019a";
var root;
var owner;
var item;
var crib_mc;
var bitty_mc;
var funkey_mc;
var soundfx_mc;
var spotCoordX;
var spotCoordY;
var spotNode;
var lockMe;
var newTeleport;
var wrongReason;
var activeFunkeyNum;
init();
