class CNative extends CBot
{
   var nLoseCoins = 0;
   var bInFight = false;
   var nSaveFrame = 1;
   function CNative()
   {
      super();
   }
   function init() /*: 5 */
   {
      super.init();
      this.isNative = true;
      this.isHunter = false;
      this.wasHunter = false;
      this.isRunner = true;
      this.unwatch("isVisible");
      this.isVisible = false;
      this.watch("isVisible", this.onVisibleChanged, this);
      this.addAction({name: "rotateTo", arg: "stop"});
   }
   function initSFX(Void)
   {
      this.attachMovie("soundfx_mc", "steal_sfx", this.getNextHighestDepth());
      this.steal_sfx.init("coin_steal");
   }
   function onVisibleChanged(prop, oldVal, newVal, owner) /*: 7 0 6 3 2 */
   {
      if(oldVal != newVal)
      {
         if(newVal == true)
         {
            if(!owner.isHunter)
            {
               if(this.isWalker)
               {
                  owner.walking();
               }
               else
               {
                  owner.addAction({name: "initImmobileNative", arg: null});
               }
            }
            else
            {
               owner.hunt();
            }
            owner.loadAvatar(owner.data.url);
         }
         else if(!owner.isHunter)
         {
            if(owner.isHenchman)
            {
               owner.owner.removeHenchman(this);
            }
            else
            {
               if(this.isWalker)
               {
                  owner.stopWalking();
               }
               else
               {
                  owner.clearActions();
               }
               owner.unloadAvatar();
            }
         }
      }
      return newVal;
   }
   function walking(Void) /*: 10 0 */
   {
      CLogger.trace("CNative::walking: " + this + " " + this.isActive);
      if(this.isActive == false)
      {
         return;
      }
      var _loc3_ = {x: this._x, y: this._y};
      this.owner.localToGlobal(_loc3_);
      var _loc5_ = {x: _loc3_.x - 300, y: _loc3_.y - 300};
      var _loc7_ = {x: _loc3_.x + 300, y: _loc3_.y + 300};
      var _loc4_ = this.owner.grid_mc.getRandomNode(_loc5_, _loc7_);
      CLogger.trace("CNative::walking: " + _loc4_);
      if(_loc4_ != null)
      {
         _loc6_ = this.owner.grid_mc.pathFinder.getPath(this.node, _loc4_);
         if(_loc6_.length > 0)
         {
            this.walkToNode(_loc4_);
            return;
         }
      }
      _global.clearTimeout(this.nWalkTimeout);
      this.nWalkTimeout = _global.setTimeout(this, "walking", 1000);
   }
   function hunt(__n)
   {
      CLogger.trace("CNative::hunt: " + this.node.x + " " + this.node.y);
      if(!this.isActive)
      {
         return;
      }
      var _loc3_ = __n == null ? this.owner.bitty_mc.node : __n;
      if(_loc3_ != null)
      {
         _loc4_ = this.owner.grid_mc.pathFinder.getPath(this.node, _loc3_);
         if(_loc4_.length > 0)
         {
            _global.clearTimeout(this.nWalkTimeout);
            this.nWalkTimeout = _global.setTimeout(this, "walkToNode", 33, _loc3_);
         }
         else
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
            return;
         }
      }
      else
      {
         this.owner.removeHenchman();
         this.owner.initHunting();
      }
   }
   function initImmobileNative(Void) /*: 6 0 */
   {
      if(this.isActive == false || this.isVisible == false)
      {
         return;
      }
      var _loc3_ = Math.floor(Math.random() * 5) * 1000;
      _global.setTimeout(this, "addAction", _loc3_, {name: "startIdleAnimation", arg: null});
      _global.setTimeout(this, "initImmobileNative", _loc3_ + 5000);
   }
}
