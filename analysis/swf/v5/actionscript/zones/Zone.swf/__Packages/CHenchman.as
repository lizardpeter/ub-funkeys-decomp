class CHenchman extends CBot
{
   var _x;
   var _y;
   var approach_sfx;
   var attachMovie;
   var container_mc;
   var getNextHighestDepth;
   var isActive;
   var isHenchman;
   var isHunter;
   var isRunner;
   var isVisible;
   var nWalkTimeout;
   var node;
   var owner;
   var steal_sfx;
   var unwatch;
   var walkToNode;
   var wasHunter;
   var watch;
   function CHenchman()
   {
      super();
   }
   function init()
   {
      super.init();
      this.isHenchman = true;
      this.isHunter = false;
      this.wasHunter = false;
      this.isRunner = true;
      this.unwatch("isVisible");
      this.watch("isVisible",this.onVisibleChanged,this);
   }
   function initSFX(Void)
   {
      this.attachMovie("soundfx_mc","steal_sfx",this.getNextHighestDepth());
      this.steal_sfx.init("coin_steal");
      this.attachMovie("soundfx_mc","approach_sfx",this.getNextHighestDepth());
      if(this.owner.sId == "night")
      {
         this.approach_sfx.init("bchat_goya");
      }
      else
      {
         this.approach_sfx.init("henchman_appear");
      }
   }
   function onVisibleChanged(prop, oldVal, newVal, owner)
   {
      if(oldVal != newVal)
      {
         if(newVal)
         {
            if(owner.isHunter)
            {
               owner.approach_sfx.playSound(1);
            }
         }
         else if(!owner.isHunter && owner.owner.sId != "realm")
         {
            CLogger.trace(">>> HENCHMAN is removed outside the screen");
            _global.clearTimeout(owner.nWalkTimeout);
            owner.owner.removeHenchman(this);
         }
      }
      return newVal;
   }
   function walking(Void)
   {
      _global.clearTimeout(this.nWalkTimeout);
      if(!this.isActive || this.isHunter)
      {
         return undefined;
      }
      var _loc3_ = {x:this._x,y:this._y};
      this.owner.localToGlobal(_loc3_);
      var _loc5_ = {x:_loc3_.x - 300,y:_loc3_.y - 300};
      var _loc7_ = {x:_loc3_.x + 300,y:_loc3_.y + 300};
      var _loc4_ = this.owner.grid_mc.getRandomNode(_loc5_,_loc7_);
      var _loc6_;
      if(_loc4_ != null)
      {
         _loc6_ = this.owner.grid_mc.pathFinder.getPath(this.node,_loc4_);
         if(_loc6_.length > 0)
         {
            if(this.owner.sId == "day")
            {
               this.daliPopOut();
               this.nWalkTimeout = _global.setTimeout(this,"walkToNode",2000,_loc4_);
            }
            else
            {
               this.walkToNode(_loc4_);
            }
            return undefined;
         }
      }
      this.nWalkTimeout = _global.setTimeout(this,"walking",2000);
      if(this.owner.sId == "day")
      {
         this.daliPopOut();
      }
   }
   function hunt(__n)
   {
      CLogger.trace("CHenchman::hunt: " + this.isActive + " x=" + __n.x + " y=" + __n.y);
      _global.clearTimeout(this.nWalkTimeout);
      if(!this.isActive)
      {
         return undefined;
      }
      var _loc3_ = __n != null ? __n : this.owner.bitty_mc.node;
      var _loc5_;
      if(_loc3_ != null)
      {
         _loc5_ = this.owner.grid_mc.pathFinder.getPath(this.node,_loc3_);
         if(_loc5_.length > 0)
         {
            _global.clearTimeout(this.nWalkTimeout);
            this.nWalkTimeout = _global.setTimeout(this,"walkToNode",30,_loc3_,_loc5_);
         }
         else if(this.isVisible)
         {
            this.owner.henchmanStopHunting();
         }
         else
         {
            this.owner.removeHenchman();
            this.owner.initHunting();
         }
      }
      else
      {
         this.owner.removeHenchman();
         this.owner.initHunting();
      }
   }
   function daliPopOut(Void)
   {
      this.container_mc.gotoAndStop(1);
   }
}
