class grid.pathFinding.AStar
{
   var closedList;
   var grid_mc;
   var openList;
   var turnCost = 0;
   function AStar(__grid)
   {
      this.grid_mc = __grid;
      this.init();
   }
   function init(Void)
   {
      this.closedList = new Array();
      this.setMinimizeTurns(true);
   }
   function setMinimizeTurns(__flag)
   {
      this.turnCost = __flag != true ? 0 : 0.5;
   }
   function getPath(__p1, __p2, __pathOnly)
   {
      var _loc19_ = new Array();
      this.grid_mc.resetForPathFinding();
      this.openList = new Array();
      var _loc21_ = this.grid_mc.getNodeAt(__p1);
      var _loc9_ = this.grid_mc.getNodeAt(__p2);
      var _loc22_ = this.grid_mc.isNodeFree(__p2);
      if(!_loc22_)
      {
         this.grid_mc.setNodeFree(__p2);
      }
      _loc21_.f = this.grid_mc.getDistance(_loc21_,_loc9_);
      this.openList.push(_loc21_);
      var _loc17_ = 0;
      var _loc15_ = true;
      var _loc11_;
      var _loc10_;
      var _loc12_;
      var _loc4_;
      var _loc14_;
      var _loc13_;
      var _loc16_;
      var _loc6_;
      var _loc2_;
      var _loc8_;
      var _loc7_;
      var _loc3_;
      var _loc5_;
      while(_loc15_)
      {
         _loc17_ = _loc17_ + 1;
         _loc11_ = 100000;
         _loc10_ = -1;
         _loc12_ = this.openList.length;
         if(_loc12_ == 0 || _loc17_ > 200)
         {
            _loc15_ = false;
            break;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc12_)
         {
            if(this.openList[_loc4_].f < _loc11_)
            {
               _loc11_ = this.openList[_loc4_].f;
               _loc10_ = _loc4_;
            }
            _loc4_ = _loc4_ + 1;
         }
         _loc14_ = this.openList[_loc10_];
         this.openList.splice(_loc10_,1);
         _loc14_.closed = true;
         if(__pathOnly != null && __pathOnly == false)
         {
            _loc13_ = this.grid_mc.getAllNeighborsForNode(_loc14_);
         }
         else
         {
            _loc13_ = this.grid_mc.getNeighborsForNode(_loc14_);
         }
         _loc16_ = _loc13_.length;
         _loc6_ = 0;
         while(_loc6_ < _loc16_)
         {
            _loc2_ = _loc13_[_loc6_];
            if(!(_loc2_ == undefined || _loc2_.closed == true))
            {
               if(_loc2_.x == _loc9_.x && _loc2_.y == _loc9_.y)
               {
                  _loc2_.parent = _loc14_;
                  _loc15_ = false;
                  break;
               }
               _loc8_ = this.openList.length;
               _loc7_ = false;
               _loc3_ = 0;
               while(_loc3_ < _loc8_)
               {
                  if(this.openList[_loc3_].x == _loc2_.x && this.openList[_loc3_].y == _loc2_.y)
                  {
                     _loc7_ = true;
                     break;
                  }
                  _loc3_ = _loc3_ + 1;
               }
               _loc5_ = this.getTurnCost(_loc14_.parent,_loc14_,_loc2_);
               if(_loc7_ == true)
               {
                  if(_loc2_.g > _loc14_.g + _loc2_.d + _loc5_)
                  {
                     _loc2_.parent = _loc14_;
                     _loc2_.g = _loc14_.g + _loc2_.d + _loc5_;
                     _loc2_.f = _loc2_.g + _loc2_.h;
                  }
               }
               else
               {
                  this.openList.push(_loc2_);
                  _loc2_.parent = _loc14_;
                  _loc2_.g = _loc14_.g + _loc2_.d + _loc5_;
                  _loc2_.h = this.grid_mc.getDistance(_loc2_,_loc9_);
                  _loc2_.f = _loc2_.g + _loc2_.h;
               }
            }
            _loc6_ = _loc6_ + 1;
         }
      }
      if(_loc9_.parent != null)
      {
         _loc14_ = _loc9_;
         _loc19_.push(_loc14_);
         while(_loc14_.parent)
         {
            _loc14_ = _loc14_.parent;
            _loc19_.push(_loc14_);
         }
      }
      else
      {
         trace("CAN\'T FIND A PATH from " + __p1.x + "x" + __p1.y + " to " + __p2.x + "x" + __p2.y + "\n");
      }
      if(_loc22_ == false)
      {
         this.grid_mc.setNodeBusy(__p2);
      }
      return _loc19_;
   }
   function getTurnCost(__n1, __n2, __n3)
   {
      var _loc3_ = 0;
      if(__n1 != null && __n2 != null && __n3 != null)
      {
         if(__n2.x - __n1.x != __n3.x - __n2.x || __n2.y - __n1.y != __n3.y - __n2.y)
         {
            _loc3_ = this.turnCost;
         }
      }
      return _loc3_;
   }
}
