class CHenchman extends CBot
{
   var _parent;
   var _x;
   var _y;
   var approach_sfx;
   var attachMovie;
   var container_mc;
   var currPos;
   var getNextHighestDepth;
   var isActive;
   var isHenchman;
   var isHunter;
   var isVisible;
   var nWalkTime;
   var node;
   var onEnterFrame;
   var owner;
   var steal_sfx;
   var unwatch;
   var walkToNode;
   var watch;
   var nLoseCoins = 0;
   var bInFight = false;
   var nSaveFrame = 1;
   function CHenchman()
   {
      super();
   }
   function init()
   {
      super.init();
      this.isHenchman = true;
      this.isHunter = false;
      this.unwatch("isVisible");
      this.watch("isVisible",this.onVisibleChanged,this);
   }
   function initSFX(Void)
   {
      this.attachMovie("soundfx_mc","steal_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","approach_sfx",this.getNextHighestDepth());
      this.steal_sfx.init("coin_steal");
      this.approach_sfx.init("henchman_appear");
   }
   function onVisibleChanged(prop, oldVal, newVal, owner)
   {
      if(oldVal != newVal)
      {
         CLogger.trace("CHenchman::onVisibleChanged: " + oldVal + " " + newVal);
         if(newVal == true)
         {
            if(owner.isHunter == true)
            {
               CLogger.trace("CHenchman::onVisibleChanged: playSound");
               owner.approach_sfx.playSound(1);
            }
         }
         else if(owner.isHunter == false)
         {
            CLogger.trace(">>> HENCHMAN is removed outside the screen");
            owner.owner.removeHenchman(true);
         }
      }
      return newVal;
   }
   function walking(Void)
   {
      if(this.isActive == false)
      {
         return undefined;
      }
      this.currPos = {x:this._x,y:this._y};
      this.owner.localToGlobal(this.currPos);
      var _loc4_ = {x:this.currPos.x - 300,y:this.currPos.y - 300};
      var _loc6_ = {x:this.currPos.x + 300,y:this.currPos.y + 300};
      var _loc3_ = this.owner.grid_mc.getRandomNode(_loc4_,_loc6_);
      var _loc5_;
      if(_loc3_ != null)
      {
         _loc5_ = this.owner.grid_mc.pathFinder.getPath(this.node,_loc3_);
         if(_loc5_.length > 0)
         {
            this.walkToNode(_loc3_);
            return undefined;
         }
      }
      _global.setTimeout(this,"walking",1000);
   }
   function hunt(__n)
   {
      CLogger.trace("CHenchman::hunt: " + this.node.x + " " + this.node.y);
      if(this.isActive == false)
      {
         return undefined;
      }
      var _loc3_ = __n != null ? __n : this.owner.bitty_mc.node;
      var _loc4_;
      if(_loc3_ != null)
      {
         CLogger.trace("CHenchman::hunt: from " + this.node.x + " " + this.node.y + "  to " + _loc3_.x + " " + _loc3_.y);
         _loc4_ = this.owner.grid_mc.pathFinder.getPath(this.node,_loc3_);
         if(_loc4_.length <= 0)
         {
            if(this.isVisible == true)
            {
               this.owner.henchmanStopHunting();
            }
            else
            {
               this.owner.removeHenchman();
               this.owner.initHunting();
            }
            return undefined;
         }
         _global.clearTimeout(this.nWalkTime);
         this.nWalkTime = _global.setTimeout(this,"walkToNode",33,_loc3_);
      }
      else
      {
         this.owner.removeHenchman();
         this.owner.initHunting();
      }
   }
   function showFight(__funkeyUrl, __direction, __coins)
   {
      CLogger.trace("CHenchman::showFight:: " + __funkeyUrl + "  " + __direction + "  " + __coins);
      this.bInFight = true;
      if(__direction != undefined)
      {
         this.nSaveFrame = this.container_mc._currentframe;
         this.container_mc.gotoAndStop("fight_" + __direction);
         _global.setTimeout(this,"loadFunkey4Fight",50,__funkeyUrl);
      }
      if(__coins != undefined)
      {
         this.nLoseCoins = __coins;
         _global.setTimeout(this,"stealCoins",200,__coins);
      }
   }
   function stealCoins(__coins)
   {
      CLogger.trace("CHenchman::stealCoins:: " + __coins);
      this.container_mc.counting1_mc.num = __coins;
      this.container_mc.counting1_mc.gotoAndPlay(1);
      this.container_mc.counting2_mc.num = __coins - 1;
      _global.setTimeout(this.container_mc.counting2_mc,"gotoAndPlay",350,1);
      this.container_mc.counting3_mc.num = __coins - 2;
      _global.setTimeout(this.container_mc.counting3_mc,"gotoAndPlay",700,1);
      this.steal_sfx.playSound(1000);
   }
   function stopFight(Void)
   {
      CLogger.trace("CHenchman::stopFight: " + this.owner + " " + this.bInFight);
      if(this.bInFight == false)
      {
         return undefined;
      }
      this.steal_sfx.stopSound();
      this.bInFight = false;
      this.container_mc.gotoAndStop(this.nSaveFrame);
      this.owner.bitty_mc._visible = true;
      this.owner.changeMoney(-1 * this.nLoseCoins);
      this.owner.henchmanFreesBitty(this.nLoseCoins);
   }
   function loadFunkey4Fight(__funkeyUrl)
   {
      this.container_mc.funkey_mc._visible = false;
      this.container_mc.createEmptyMovieClip("loader_mc",this.getNextHighestDepth());
      this.container_mc.loader_mc.onEnterFrame = function()
      {
         if(this._parent.funkey_mc.getBytesTotal() == this._parent.funkey_mc.getBytesLoaded() && this._parent.funkey_mc._width > 0)
         {
            this._parent._parent.owner.bitty_mc._visible = false;
            this._parent.funkey_mc.gotoAndStop("shake");
            this._parent.funkey_mc._visible = true;
            this.onEnterFrame = null;
         }
      };
      this.container_mc.funkey_mc.loadMovie(__funkeyUrl);
   }
}
