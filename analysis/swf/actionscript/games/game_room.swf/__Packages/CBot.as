class CBot extends CBitty
{
   var _x;
   var _y;
   var currPos;
   var isActive;
   var isWalker;
   var node;
   var owner;
   var timeouts_array;
   var watch;
   function CBot()
   {
      super();
   }
   function init()
   {
      super.init();
      this.isBot = true;
      this.watch("isVisible",this.onVisibleChanged,this);
   }
   function onVisibleChanged(prop, oldVal, newVal, owner)
   {
      var _loc5_;
      if(oldVal != newVal)
      {
         if(this.isWalker == true)
         {
            _loc5_ = newVal != true ? this.stopWalking() : this.walking();
         }
         else
         {
            _loc5_ = newVal != true ? this.clearActions() : this.addAction({name:"startIdleAnimation",arg:null});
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
      var _loc4_;
      var _loc8_;
      var _loc3_;
      if(this.owner.sType == "zone")
      {
         _loc4_ = {x:this.currPos.x - 150,y:this.currPos.y - 105};
         _loc8_ = {x:this.currPos.x + 150,y:this.currPos.y + 105};
         _loc3_ = this.owner.grid_mc.getRandomNode(_loc4_,_loc8_);
      }
      else
      {
         _loc4_ = {x:(this.currPos.x - 400 >= 0 ? this.currPos.x - 400 : 0),y:(this.currPos.y - 300 >= 0 ? this.currPos.y - 300 : 0)};
         _loc8_ = {x:(this.currPos.x + 400 <= 800 ? this.currPos.x + 400 : 800),y:(this.currPos.y + 300 <= 600 ? this.currPos.y + 300 : 600)};
         _loc3_ = this.owner.grid_mc.getRandomNode(_loc4_,_loc8_);
      }
      var _loc7_;
      var _loc5_;
      var _loc6_;
      if(_loc3_ != null)
      {
         _loc7_ = this.owner.grid_mc.pathFinder.getPath(this.node,_loc3_);
         if(_loc7_.length > 0)
         {
            _loc5_ = Math.floor(Math.random() * this.timeouts_array.length);
            _loc6_ = 1000 * this.timeouts_array[_loc5_];
            _global.setTimeout(this,"walkToNode",_loc6_,_loc3_);
            return undefined;
         }
      }
      _global.setTimeout(this,"walking",2000);
   }
}
