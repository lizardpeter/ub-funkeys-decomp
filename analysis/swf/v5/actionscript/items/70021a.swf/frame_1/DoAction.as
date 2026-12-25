function init()
{
   root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
   item = this._parent;
   owner = item.owner;
   crib_mc = this._parent._parent;
   bitty_mc = crib_mc.bitty_mc;
   _mc.stop();
   lockMe = false;
   this.soundfx_mc = this.attachMovie("soundfx_mc","fontain_sfx",this.getNextHighestDepth());
   this.soundfx_mc.init("cln2",false);
   this._parent._parent.addSFXSound(this.soundfx_mc);
}
function putIt(Void)
{
}
function dragIt(_phantom)
{
   this._visible = false;
   endCleaning();
}
function stopDragIt()
{
   this._visible = true;
}
function clickOnIt(resievedXML)
{
   if(lockMe)
   {
      return undefined;
   }
   CLogger.trace("ELEPHANT :: resievedXML= " + resievedXML);
   var _loc4_;
   var _loc5_;
   var _loc3_;
   var _loc2_;
   if(!resievedXML)
   {
      if(this.owner.sType == "crib_chat")
      {
         return undefined;
      }
      sendItemClicked(this.item.cnt.toString(),this.owner.room_screen_id);
      this.bitty_mc = owner.bitty_mc;
   }
   else
   {
      _loc4_ = resievedXML.attributes.id;
      _loc5_ = resievedXML.attributes.s;
      _loc3_ = this.owner.ChatPluginMng.aPlayers.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(_loc4_ == this.owner.ChatPluginMng.aPlayers[_loc2_].id)
         {
            this.bitty_mc = this.owner.ChatPluginMng.aScreens[_loc5_][this.owner.ChatPluginMng.aPlayers[_loc2_].avatar];
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   var _loc7_ = {x:-18,y:210};
   this.localToGlobal(_loc7_);
   var _loc6_ = this.owner.grid_mc.getNodeAtCrd(_loc7_);
   if(_loc6_.x == this.bitty_mc.node.x && _loc6_.y == this.bitty_mc.node.y)
   {
      this.startCleaning(this.bitty_mc);
   }
   else if(this.owner.grid_mc.isNodeFree(_loc6_))
   {
      this.bitty_mc.walkToNode(_loc6_);
      this.bitty_mc.addEvent({node:_loc6_,owner:this,method:"startCleaning",arg:[this.bitty_mc]});
   }
}
function startCleaning(__bitty)
{
   _mc.gotoAndStop(2);
   lockMe = true;
   if(!this.owner.grid_mc)
   {
      return undefined;
   }
   this.bitty_mc = __bitty;
   this.bitty_mc.rotate("stop");
   this.bitty_mc.setGuided(false);
   this.bitty_mc.setActive(false);
   this.funkey_mc = this._mc.el_mc.funkey_mc.attachMovie("bot_mc","funkey_mc",BITTY_DEPTH,{data:this.bitty_mc.data});
   CLogger.trace("ELEPHANT :: halo_mc: " + this.funkey_mc.halo_mc);
   if(this.bitty_mc != owner.bitty_mc)
   {
      this.funkey_mc.halo_mc.gotoAndStop("bot");
   }
   this.funkey_mc.onAvatarLoaded = mx.utils.Delegate.create(this,onAttachFunkey);
}
function onAttachFunkey()
{
   this.bitty_mc._visible = false;
   this.funkey_mc.nNewDirtLevel = this.bitty_mc.nDirtLevel;
   this.funkey_mc.switchingDirtLevel();
}
function cleanFunkey()
{
   if(this.bitty_mc == owner.bitty_mc)
   {
      root.User.setDirtLevel(0);
   }
   else
   {
      this.bitty_mc.updateDirtLevel(0);
   }
   this.funkey_mc.updateDirtLevel(0);
}
function endCleaning()
{
   this._mc.el_mc.funkey_mc.removeMovieClip(funkey_mc);
   this.bitty_mc.setGuided(true);
   this.bitty_mc.setActive(true);
   this.bitty_mc._visible = true;
   _mc.gotoAndStop(1);
   lockMe = false;
}
function playCleaningSound()
{
   this.soundfx_mc.playSound(1);
}
function stopCleaningSound()
{
   this.soundfx_mc.stopSound();
}
function sendItemClicked(__ord, __sid)
{
   CLogger.trace("ELEPHANT :: onItemClick: " + __ord + " | " + __sid);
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
stop();
var rid = "70021a";
var root;
var owner;
var item;
var crib_mc;
var bitty_mc;
var funkey_mc;
var soundfx_mc;
var lockMe;
init();
