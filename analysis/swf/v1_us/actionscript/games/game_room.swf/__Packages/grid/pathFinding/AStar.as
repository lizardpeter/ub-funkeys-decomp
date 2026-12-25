class grid.pathFinding.AStar
{
   var closedList;
   var grid_mc;
   var openList;
   function AStar(__grid)
   {
      this.grid_mc = __grid;
      this.init();
   }
   function init(Void)
   {
      this.closedList = new Array();
   }
   function getPath(__p1, __p2)
   {
      var _loc17_ = new Array();
      this.grid_mc.resetForPathFinding();
      this.openList = new Array();
      var _loc19_ = this.grid_mc.getNodeAt(__p1);
      var _loc8_ = this.grid_mc.getNodeAt(__p2);
      var _loc20_ = this.grid_mc.isNodeFree(__p2);
      if(_loc20_ == false)
      {
         this.grid_mc.setNodeFree(__p2);
      }
      _loc19_.f = this.grid_mc.getDistance(_loc19_,_loc8_);
      this.openList.push(_loc19_);
      var _loc16_ = 0;
      var _loc14_ = true;
      var _loc10_;
      var _loc9_;
      var _loc11_;
      var _loc4_;
      var _loc13_;
      var _loc12_;
      var _loc15_;
      var _loc5_;
      var _loc2_;
      var _loc7_;
      var _loc6_;
      var _loc3_;
      while(_loc14_)
      {
         _loc16_ = _loc16_ + 1;
         _loc10_ = 100000;
         _loc9_ = -1;
         _loc11_ = this.openList.length;
         if(_loc11_ == 0 || _loc16_ > 200)
         {
            _loc14_ = false;
            break;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc11_)
         {
            if(this.openList[_loc4_].f < _loc10_)
            {
               _loc10_ = this.openList[_loc4_].f;
               _loc9_ = _loc4_;
            }
            _loc4_ = _loc4_ + 1;
         }
         _loc13_ = this.openList[_loc9_];
         this.openList.splice(_loc9_,1);
         _loc13_.closed = true;
         _loc12_ = this.grid_mc.getNeighborsForNode(_loc13_);
         _loc15_ = _loc12_.length;
         _loc5_ = 0;
         while(_loc5_ < _loc15_)
         {
            _loc2_ = _loc12_[_loc5_];
            if(!(_loc2_ == undefined || _loc2_.closed == true))
            {
               if(_loc2_.x == _loc8_.x && _loc2_.y == _loc8_.y)
               {
                  _loc2_.parent = _loc13_;
                  _loc14_ = false;
                  break;
               }
               _loc7_ = this.openList.length;
               _loc6_ = false;
               _loc3_ = 0;
               while(_loc3_ < _loc7_)
               {
                  if(this.openList[_loc3_].x == _loc2_.x && this.openList[_loc3_].y == _loc2_.y)
                  {
                     _loc6_ = true;
                     break;
                  }
                  _loc3_ = _loc3_ + 1;
               }
               if(_loc6_ == true)
               {
                  if(_loc2_.g > _loc13_.g + _loc2_.d)
                  {
                     _loc2_.parent = _loc13_;
                     _loc2_.g = _loc13_.g + _loc2_.d;
                     _loc2_.f = _loc2_.g + _loc2_.h;
                  }
               }
               else
               {
                  this.openList.push(_loc2_);
                  _loc2_.parent = _loc13_;
                  _loc2_.g = _loc13_.g + _loc2_.d;
                  _loc2_.h = this.grid_mc.getDistance(_loc2_,_loc8_);
                  _loc2_.f = _loc2_.g + _loc2_.h;
               }
            }
            _loc5_ = _loc5_ + 1;
         }
      }
      if(_loc8_.parent != null)
      {
         _loc13_ = _loc8_;
         _loc17_.push(_loc13_);
         while(_loc13_.parent)
         {
            _loc13_ = _loc13_.parent;
            _loc17_.push(_loc13_);
         }
      }
      if(_loc20_ == false)
      {
         this.grid_mc.setNodeBusy(__p2);
      }
      return _loc17_;
   }
}
