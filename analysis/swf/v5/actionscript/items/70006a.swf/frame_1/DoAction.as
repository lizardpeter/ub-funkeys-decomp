function init()
{
   CLogger.trace("PetWalking:: this: " + this);
   CLogger.trace("PetWalking:: item: " + this._parent);
   root = MovieClip(CStaticStorage.getData("APP_ROOT"));
   item = this._parent;
   owner = item.owner;
   if(!this._parent)
   {
      return undefined;
   }
   CLogger.trace("PetWalking::init: " + owner);
   isActive = !owner.grid_mc ? false : true;
   isVisible = true;
   isWalker = true;
   isRunner = false;
   defDirection = "stop";
   node = null;
   busy = new Array({x:0,y:0});
   speed = {x:0,y:0};
   target = {x:0,y:0,node:null};
   walkTarget = null;
   sAniLable = "stop";
   stopFrame = "down";
   ani_lables_array = new Array();
   ani_lables_array.stop = 1;
   ani_lables_array.down = 75;
   ani_lables_array.left_down = 5;
   ani_lables_array.left = 15;
   ani_lables_array.left_up = 25;
   ani_lables_array.up = 35;
   ani_lables_array.right_up = 45;
   ani_lables_array.right = 55;
   ani_lables_array.right_down = 65;
   ani_lables_array.left_down_to_left = 85;
   ani_lables_array.left_to_left_down = 85;
   ani_lables_array.left_to_left_up = 86;
   ani_lables_array.left_up_to_left = 86;
   ani_lables_array.left_up_to_up = 87;
   ani_lables_array.up_to_left_up = 87;
   ani_lables_array.up_to_right_up = 88;
   ani_lables_array.right_up_to_up = 88;
   ani_lables_array.right_up_to_right = 89;
   ani_lables_array.right_to_right_up = 89;
   ani_lables_array.right_to_right_down = 90;
   ani_lables_array.right_down_to_right = 90;
   ani_lables_array.right_down_to_down = 91;
   ani_lables_array.down_to_right_down = 91;
   ani_lables_array.down_to_left_down = 92;
   ani_lables_array.left_down_to_down = 92;
   rotation_array = new Array("down","left_down","left","left_up","up","right_up","right","right_down");
   rnd_directions_array = new Array("stop","left_down","left","right","right_down");
   idle_lables_array = new Array("idle1","idle2","idle3");
   timeouts_array = new Array(0,10,0,0,0,0,8,0,0,0,9,0,0,7);
   WALK_STEPS = 10;
   CHANGE_DEPTH_STEP = 6;
   RUN_STEPS = 5;
   MIN_NODES_TO_RUN = 7;
   actions_array = new Array();
   action_mc = this.createEmptyMovieClip("action_mc",100);
   action_mc.onEnterFrame = function()
   {
      this._parent.nextAction();
   };
   _global.setTimeout(this,"initSFX",100);
}
function initSFX(Void)
{
   this.attachMovie("soundfx_mc","walk_sfx",200);
   walk_sfx.init("bt_wal");
   owner.addSFXSound(walk_sfx);
}
function stopSound(Void)
{
   walk_sfx.stopSound();
}
function destroy(Void)
{
   setActive(false);
   clearActions();
   owner.grid_mc.clearObjectBusy(item);
   _global.clearTimeout(nIdleTimeout);
   _global.clearTimeout(nChangePathTimeout);
   _global.clearTimeout(nWalkTimeout);
}
function setActive(__flag)
{
   if(__flag == null)
   {
      return undefined;
   }
   isActive = __flag;
   if(isActive)
   {
      _global.clearTimeout(nIdleTimeout);
      nIdleTimeout = _global.setTimeout(this,"startIdleAnimation",3000);
   }
   else
   {
      stopSound();
   }
}
function addAction(__action)
{
   if(__action != null)
   {
      if(actions_array.length == 0)
      {
         action_mc.onEnterFrame = function()
         {
            this._parent.nextAction();
         };
      }
      actions_array.push(__action);
      _global.clearTimeout(nIdleTimeout);
   }
}
function insertAction(__action)
{
   if(__action != null)
   {
      actions_array.unshift(__action);
   }
}
function clearActions(Void)
{
   var _loc2_ = actions_array.length;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_)
   {
      if(actions_array[_loc1_].name != "doStep")
      {
         actions_array.splice(_loc1_);
         return undefined;
      }
      _loc1_ = _loc1_ + 1;
   }
}
function clearAllActions(Void)
{
   actions_array = new Array();
}
function nextAction(Void)
{
   var _loc1_ = actions_array.length;
   _loc1_ = _loc1_ - 1;
   doAction();
   if(_loc1_ >= 0 && actions_array.length > _loc1_)
   {
      doAction();
   }
}
function doAction(Void)
{
   var _loc3_ = actions_array.shift();
   if(_loc3_ != null && this[_loc3_.name] != null)
   {
      this[_loc3_.name](_loc3_.arg);
   }
   if(actions_array.length == 0)
   {
      stopWalking();
      action_mc.onEnterFrame = null;
      if(isActive)
      {
         _global.clearTimeout(nIdleTimeout);
         nIdleTimeout = _global.setTimeout(this,"startIdleAnimation",3000);
         if(isVisible && isWalker)
         {
            walking();
         }
      }
   }
}
function serverSaidWalkToNode(resievedXML)
{
   CLogger.trace("ANIITEMS :: resievedXML: " + resievedXML);
   var _loc1_ = resievedXML.firstChild;
   var _loc3_ = _loc1_.attributes.x;
   var _loc2_ = _loc1_.attributes.y;
   walkToNode({x:_loc3_,y:_loc2_},null);
}
function walkToNode(__n, __path)
{
   _global.clearTimeout(nChangePathTimeout);
   _global.clearTimeout(nWalkTimeout);
   CLogger.trace("PetWalking::walkToNode: " + __n.x + ":" + __n.y);
   if(!isActive)
   {
      return false;
   }
   if(node.x == __n.x && node.y == __n.y)
   {
      CLogger.trace("ATTEMPT TO WALK TO THE SAME NODE! " + this);
      return false;
   }
   if((speed.x != 0 || speed.y != 0) && target.node != null && target.node.x == __n.x && target.node.x == __n.x)
   {
      CLogger.trace("ALREADY WALK TO THIS NODE! " + this);
      return false;
   }
   clearActions();
   var _loc5_;
   var _loc11_;
   if(__path != null && __path.length > 0)
   {
      _loc5_ = __path.slice();
   }
   else
   {
      _loc11_ = !((speed.x != 0 || speed.y != 0) && target.node != null) ? node : target.node;
      _loc5_ = owner.grid_mc.pathFinder.getPath(_loc11_,__n);
   }
   var _loc4_;
   var _loc3_;
   if(_loc5_.length > 0)
   {
      CLogger.trace("PetWalking::walkToNode: " + _loc5_.length);
      if(walkTarget == null || walkTarget.x != _loc5_[0].x || walkTarget.y != _loc5_[0].y)
      {
         clearEvents();
      }
      walkTarget = {x:_loc5_[0].x,y:_loc5_[0].y};
      _loc5_.reverse();
      _loc5_.shift();
      _loc4_ = _loc5_.length;
      _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         addAction({name:"stepToNode",arg:{n:_loc5_[_loc3_],run:(!(_loc4_ < MIN_NODES_TO_RUN || _loc3_ == _loc4_ - 1) ? true : false)}});
         _loc3_ = _loc3_ + 1;
      }
      walk_sfx.stopSound();
      walk_sfx.playSound(1000);
      if(this.owner.sType != "crib_chat")
      {
         sendItemWalk(this.item.cnt.toString(),this.owner.room_screen_id,__n.x.toString(),__n.y.toString());
      }
   }
   return _loc5_.length > 0;
}
function walking(Void)
{
   CLogger.trace("PetWalking::walking: " + isActive);
   _global.clearTimeout(nWalkTimeout);
   if(this.owner.sType == "crib_chat")
   {
      return undefined;
   }
   if(!isActive)
   {
      return undefined;
   }
   var _loc3_ = owner.grid_mc.getRandomNode({x:0,y:0},{x:800,y:600});
   CLogger.trace("PetWalking::walking: FROM=" + node.x + ":" + node.y + " TO=" + _loc3_.x + ":" + _loc3_.y);
   var _loc4_;
   var _loc5_;
   if(_loc3_ != null)
   {
      _loc4_ = owner.grid_mc.pathFinder.getPath(node,_loc3_);
      if(_loc4_.length > 2)
      {
         _loc5_ = 1000 * this.timeouts_array[Math.floor(Math.random() * this.timeouts_array.length)];
         nWalkTimeout = _global.setTimeout(this,"walkToNode",_loc5_,_loc3_,_loc4_);
         return undefined;
      }
      if(_loc4_.length == 2)
      {
         stopWalking();
         return undefined;
      }
   }
   nWalkTimeout = _global.setTimeout(this,"walking",3000);
}
function stopWalking(Void)
{
   clearActions();
   walkTarget = null;
   stopSound();
   this.owner.saveItem(this.item,null,"1");
}
function changePath(__n, __cnt)
{
   CLogger.trace("PetWalking::changePath: " + __n.x + ":" + __n.y + " cnt=" + __cnt + " t=" + getTimer());
   _global.clearTimeout(nChangePathTimeout);
   _global.clearTimeout(nWalkTimeout);
   if(__n == null || !isActive)
   {
      return undefined;
   }
   if(__cnt > 10)
   {
      CLogger.trace("PetWalking:: Can\'t finish walking to " + __n.x + ":" + __n.y);
      walking();
      return undefined;
   }
   var _loc5_ = owner.grid_mc.pathFinder.getPath(node,__n);
   if(_loc5_.length > 0)
   {
      walkToNode(__n);
   }
   else
   {
      nChangePathTimeout = _global.setTimeout(this,"changePath",2000,__n,__cnt + 1);
   }
}
function stepToNode(__arg)
{
   CLogger.trace("PetWalking::stepToNode: " + __arg.n.x + " " + __arg.n.y);
   var _loc8_;
   var _loc6_;
   var _loc5_;
   var _loc1_;
   var _loc7_;
   if(!owner.grid_mc.isNodeFree(__arg.n))
   {
      clearActions();
      stopSound();
      if(walkTarget != null)
      {
         _loc8_ = owner.grid_mc.getCrdDistance(__arg.n,walkTarget);
         if(_loc8_.dx <= 1 && _loc8_.dy <= 1)
         {
            stopWalking();
         }
         else
         {
            changePath(walkTarget,1);
         }
      }
   }
   else
   {
      _loc6_ = owner.grid_mc.getCrdForNode(__arg.n);
      owner.globalToLocal(_loc6_);
      target.x = _loc6_.x;
      target.y = _loc6_.y;
      target.node = __arg.n;
      _loc5_ = !(isRunner && __arg.run) ? WALK_STEPS : RUN_STEPS;
      speed.x = Math.round(10 * (target.x - item._x) / _loc5_) / 10;
      speed.y = Math.round(10 * (target.y - item._y) / _loc5_) / 10;
      _loc1_ = 0;
      while(_loc1_ < _loc5_)
      {
         insertAction({name:"doStep",arg:__arg.run});
         _loc1_ = _loc1_ + 1;
      }
      _loc7_ = getNewDirection({x:item._x,y:item._y},target);
      if(_loc7_ != sAniLable)
      {
         rotateTo(_loc7_);
      }
      nStep = 0;
   }
}
function doStep(__run)
{
   var _loc5_ = !(isRunner && __run) ? nStep : nStep * 2 + 1;
   var _loc3_ = !(isRunner && __run) ? WALK_STEPS : RUN_STEPS;
   var _loc2_ = !(isRunner && __run) ? CHANGE_DEPTH_STEP : Math.floor(CHANGE_DEPTH_STEP * 0.5);
   _mc.gotoAndStop(ani_lables_array[sAniLable] + _loc5_);
   nStep++;
   var _loc4_;
   if(nStep >= _loc3_)
   {
      target.node = null;
      item._x = target.x;
      item._y = target.y;
      speed.x = 0;
      speed.y = 0;
   }
   else
   {
      if(nStep == _loc2_)
      {
         owner.grid_mc.setNodeFree(node);
         node = target.node;
         item.node = {x:node.x,y:node.y};
         CLogger.trace("PetWalking::doStep: " + node.x + ":" + node.y);
         _loc4_ = owner.grid_mc.changeDepth(item);
         owner.grid_mc.setNodeBusy(node,item);
         CLogger.trace("PetWalking::doStep: " + item.getDepth() + " >> " + _loc4_);
      }
      if(speed.x != 0)
      {
         item._x += speed.x;
      }
      if(speed.y != 0)
      {
         item._y += speed.y;
      }
   }
}
function rotateTo(__newDir)
{
   var _loc4_ = getRotations(sAniLable,__newDir);
   var _loc5_;
   var _loc1_;
   if(_loc4_.length > 0)
   {
      _loc4_.reverse();
      _loc5_ = _loc4_.length;
      _loc1_ = 0;
      while(_loc1_ < _loc5_)
      {
         insertAction({name:"rotate",arg:_loc4_[_loc1_]});
         _loc1_ = _loc1_ + 1;
      }
   }
}
function rotate(__newLable)
{
   if(__newLable == null || __newLable == "")
   {
      return undefined;
   }
   if(__newLable.indexOf("_to_") == -1)
   {
      sAniLable = __newLable;
   }
   _mc.gotoAndStop(ani_lables_array[__newLable]);
}
function getRotations(__oldDir, __newDir)
{
   var _loc3_ = new Array();
   if(__newDir == __oldDir)
   {
      return _loc3_;
   }
   var _loc7_ = __oldDir != "stop" ? __oldDir : stopFrame;
   var _loc8_ = __newDir != "stop" ? __newDir : stopFrame;
   var _loc5_ = -1;
   var _loc4_ = -1;
   var _loc6_ = rotation_array.length;
   var _loc1_ = 0;
   while(_loc1_ < _loc6_)
   {
      if(rotation_array[_loc1_] == _loc7_)
      {
         _loc5_ = _loc1_;
      }
      if(rotation_array[_loc1_] == _loc8_)
      {
         _loc4_ = _loc1_;
      }
      _loc1_ = _loc1_ + 1;
   }
   var _loc11_ = _loc4_ - _loc5_;
   var _loc2_ = new Array();
   if(Math.abs(_loc11_) < Math.ceil(_loc6_ * 0.5))
   {
      if(_loc4_ > _loc5_)
      {
         _loc2_ = rotation_array.slice(_loc5_,_loc4_ + 1);
      }
      else
      {
         _loc2_ = rotation_array.slice(_loc4_,_loc5_ + 1);
         _loc2_.reverse();
      }
   }
   else if(_loc4_ > _loc5_)
   {
      _loc2_ = rotation_array.slice(_loc4_);
      _loc2_ = _loc2_.concat(rotation_array.slice(0,_loc5_ + 1));
      _loc2_.reverse();
   }
   else
   {
      _loc2_ = rotation_array.slice(_loc5_);
      _loc2_ = _loc2_.concat(rotation_array.slice(0,_loc4_ + 1));
   }
   _loc6_ = _loc2_.length;
   if(_loc6_ == 1)
   {
      _loc3_.push(_loc2_[0]);
   }
   else
   {
      _loc1_ = 1;
      while(_loc1_ < _loc6_)
      {
         _loc3_.push(_loc2_[_loc1_ - 1] + "_to_" + _loc2_[_loc1_]);
         _loc3_.push(_loc2_[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
   }
   if(__newDir == "stop")
   {
      _loc3_.push("stop");
   }
   return _loc3_;
}
function getNewDirection(__oldCrd, __newCrd)
{
   var _loc1_ = "";
   if(__newCrd.y == __oldCrd.y)
   {
      if(__newCrd.x > __oldCrd.x)
      {
         _loc1_ = "right";
      }
      else
      {
         _loc1_ = "left";
      }
   }
   else if(__newCrd.x == __oldCrd.x)
   {
      if(__newCrd.y > __oldCrd.y)
      {
         _loc1_ = "down";
      }
      else
      {
         _loc1_ = "up";
      }
   }
   else if(__newCrd.x != __oldCrd.x && __newCrd.y != __oldCrd.y)
   {
      if(__newCrd.x > __oldCrd.x)
      {
         if(__newCrd.y > __oldCrd.y)
         {
            _loc1_ = "right_down";
         }
         else
         {
            _loc1_ = "right_up";
         }
      }
      else if(__newCrd.y > __oldCrd.y)
      {
         _loc1_ = "left_down";
      }
      else
      {
         _loc1_ = "left_up";
      }
   }
   if(_loc1_ == "")
   {
      _loc1_ = "stop";
   }
   return _loc1_;
}
function startIdleAnimation(Void)
{
   CLogger.trace("ANIITEMS :: startIdleAnimation: " + isActive + "  " + isVisible);
   if(!isActive || !isVisible)
   {
      return undefined;
   }
   if(_mc._currentframe == ani_lables_array.stop)
   {
      if(_mc.idle_mc._currentframe > 1)
      {
         _global.clearTimeout(nIdleTimeout);
         nIdleTimeout = _global.setTimeout(this,"startIdleAnimation",3000);
      }
   }
   else
   {
      addAction({name:"rotateTo",arg:"stop"});
   }
   addAction({name:"playIdleAnimation",arg:idle_lables_array[Math.floor(Math.random() * idle_lables_array.length)]});
}
function playIdleAnimation(__lable)
{
   CLogger.trace("PetWalking::playIdleAnimation: " + __lable);
   _mc.nRepeat = 0;
   _mc.idle_mc.gotoAndPlay(__lable);
}
function dispatchFunkeyNode(funkey)
{
}
function clickOnIt(Void)
{
   if(owner.grid_mc == null)
   {
      if(_mc.idle_mc._currentframe == 1)
      {
         isActive = true;
         startIdleAnimation();
      }
      else
      {
         isActive = false;
      }
   }
}
function dragIt(_phantom)
{
   this._visible = false;
   this.clearAllActions();
   this.stopWalking();
   this.rotateTo("stop");
   this.setActive(false);
   _phantom.setActive(false);
   _global.clearTimeout(nIdleTimeout);
   _global.clearTimeout(nChangePathTimeout);
   _global.clearTimeout(nWalkTimeout);
   CLogger.trace("ANIITEMS :: stopWalking: ");
}
function stopDragIt()
{
   this._visible = true;
   _global.setTimeout(this,"getNewNode",20);
}
function getNewNode()
{
   this.setActive(true);
   node = this._parent.node;
   this.walking();
}
function sendItemWalk(__ord, __sid, __nodeX, __nodeY)
{
   CLogger.trace("ANIITEMS :: onItemWalk: " + __ord + " | " + __sid);
   if(__ord == null)
   {
      return undefined;
   }
   var _loc3_ = new XML();
   var _loc2_ = _loc3_.createElement("ia");
   _loc2_.attributes.o = __ord;
   _loc2_.attributes.s = __sid;
   _loc2_.attributes.id = "0";
   _loc2_.attributes.a = "serverSaidWalkToNode";
   _loc2_.attributes.st = "0";
   var _loc4_ = _loc3_.createElement("in");
   _loc4_.attributes.x = __nodeX;
   _loc4_.attributes.y = __nodeY;
   _loc2_.appendChild(_loc4_);
   _loc3_.appendChild(_loc2_);
   CLogger.trace("ANIITEMS :: this.owner.ChatPluginMng: " + this.owner.ChatPluginMng);
   this.owner.ChatPluginMng.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.owner.ChatPluginMng.room_type);
}
function putIt(Void)
{
   CLogger.trace("Item::putIt: " + this);
   node = this._parent.node;
   walking();
}
stop();
var root;
var owner;
var item;
var node;
var busy;
var isWalker;
var isVisible;
var isActive;
var sAniLable;
var ani_lables_array;
var idle_lables_array;
var rotation_array;
var defDirection;
var rnd_directions_array;
var stopFrame;
var speed;
var target;
var walkTarget;
var nStep;
var WALK_STEPS;
var CHANGE_DEPTH_STEP;
var isRunner;
var RUN_STEPS;
var MIN_NODES_TO_RUN;
var nIdleTimeout;
var nChangePathTimeout;
var nWalkTimeout;
var action_mc;
var actions_array;
var timeouts_array;
var walk_sfx;
rid = "70006a";
idle_lables_array = new Array("idle2","idle3");
stopFrame = "left_down";
init();
