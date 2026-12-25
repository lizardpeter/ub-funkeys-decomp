class grid.CGrid extends MovieClip
{
   var MaxCnt;
   var MinCnt;
   var START_DEPTH;
   var SumCnt;
   var X_DEPTH;
   var Y_DEPTH;
   var _bPathTraced;
   var _btn;
   var busy_array;
   var dirCnt;
   var dir_array;
   var draw_mc;
   var height;
   var mx_array;
   var net_mc;
   var nodeDiag;
   var nodeHeight;
   var nodeWidth;
   var numX;
   var numY;
   var onEnterFrame;
   var owner;
   var pathFinder;
   var pathStart_array;
   var path_array;
   var path_mc;
   var used_array;
   var width;
   var xNodes;
   var xmlData;
   var yNodes;
   var nLayer = 0;
   function CGrid()
   {
      super();
      this.START_DEPTH = 1000;
      this.X_DEPTH = 10;
      this.Y_DEPTH = 2000;
      this._bPathTraced = false;
      this.setData();
   }
   function setData(Void)
   {
      this.numX = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"x",this.numX);
      this.numY = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"y",this.numY);
      this.width = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"w",this.width);
      this.height = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"h",this.height);
      this.nodeWidth = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"nw",this.nodeWidth);
      this.nodeHeight = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"nh",this.nodeHeight);
      this.xNodes = Math.floor(this.width / this.nodeWidth);
      this.yNodes = Math.floor(this.height / this.nodeHeight) * 2;
      this.Y_DEPTH = this.yNodes * this.X_DEPTH;
      this.width = Math.floor(this.xNodes * this.nodeWidth);
      this.height = Math.floor(this.yNodes * this.nodeHeight / 2);
      this.init();
      CLogger.trace("Grid::setData: setBusy start" + getTimer());
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"busy",true).firstChild.toString();
      var _loc4_ = _loc8_.split(",");
      var _loc5_;
      var _loc2_;
      var _loc3_;
      if(_loc4_ != null)
      {
         _loc5_ = _loc4_.length;
         if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
         {
            _loc2_ = 0;
            while(_loc2_ < _loc5_)
            {
               _loc3_ = _loc4_[_loc2_].split(":");
               this.setNodeBusy({x:_loc3_[0],y:_loc3_[1]});
               _loc2_ = _loc2_ + 1;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < _loc5_)
            {
               if(this.mx_array[_loc4_[_loc2_]] != null)
               {
                  this.mx_array[_loc4_[_loc2_]].busy = true;
               }
               _loc2_ = _loc2_ + 1;
            }
         }
      }
      CLogger.trace("Grid::setData: setBusy end" + getTimer());
   }
   function init(Void)
   {
      CLogger.trace("cGrid:init: start " + getTimer());
      this._x = this.numX;
      this._y = this.numY;
      this.owner = this._parent;
      this.pathFinder = new grid.pathFinding.AStar(this);
      this.nodeDiag = 1.4;
      this.dir_array = new Array({x:1,y:0,d:1},{x:1,y:1,d:this.nodeDiag},{x:0,y:1,d:1},{x:-1,y:1,d:this.nodeDiag},{x:-1,y:0,d:1},{x:-1,y:-1,d:this.nodeDiag},{x:0,y:-1,d:1},{x:1,y:-1,d:this.nodeDiag});
      this.dirCnt = this.dir_array.length;
      this.used_array = new Array();
      if(this.mx_array == null)
      {
         this.createMatrix();
      }
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         this.draw_mc = this.createEmptyMovieClip("draw_mc",this.getNextHighestDepth());
         this.net_mc = this.draw_mc.createEmptyMovieClip("net_mc",1);
         this._btn = this.createEmptyMovieClip("_btn",this.getNextHighestDepth());
         var w = this.width;
         var h = this.height;
         with(this._btn)
         {
            _alpha = 0;
            moveTo(0,0);
            lineStyle(1,0);
            beginFill(0);
            lineTo(w,0);
            lineTo(w,h);
            lineTo(0,h);
            lineTo(0,0);
            endFill();
         }
      }
      CLogger.trace("cGrid:init: end " + getTimer());
   }
   function createMatrix(Void)
   {
      CLogger.trace("cGrid:createMatrix: " + this.xNodes + " " + this.yNodes);
      this.mx_array = new Array();
      this.busy_array = new Array();
      this.MaxCnt = Math.max(this.yNodes,this.xNodes);
      this.MinCnt = Math.min(this.yNodes,this.xNodes);
      this.SumCnt = this.yNodes + this.xNodes;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.SumCnt)
      {
         _loc2_ = 0;
         while(_loc2_ < this.SumCnt)
         {
            if(_loc3_ >= _loc2_ - this.MinCnt && _loc3_ <= _loc2_ + this.MinCnt)
            {
               if(_loc3_ >= this.MinCnt - _loc2_ - 1 && _loc3_ <= this.SumCnt - _loc2_ - 1)
               {
                  this.mx_array[_loc3_ + ":" + _loc2_] = new grid.CNode(_loc3_,_loc2_);
               }
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function getDrawMc(Void)
   {
      return this.draw_mc;
   }
   function drawGrid(color)
   {
      CLogger.trace("cGrid:drawGrid: " + color);
      color = color != null ? color : 14540253;
      var x = 0;
      var y = 0;
      var x1 = 0;
      var x2 = 0;
      var y1 = 0;
      var y2 = 0;
      var nodeWidth = this.nodeWidth;
      var nodeHeight = this.nodeHeight;
      var width = this.width;
      var height = this.height;
      with(this.draw_mc)
      {
         clear();
         while(true)
         {
            lineStyle(0,color,40);
            x += nodeWidth;
            y += nodeHeight;
            if(x > width)
            {
               x1 = width;
               y1 = 0.5 * (x - width);
            }
            else
            {
               x1 = x;
               y1 = 0;
            }
            if(y > height)
            {
               x2 = 2 * (y - height);
               y2 = height;
            }
            else
            {
               x2 = 0;
               y2 = y;
            }
            if(x1 == x2 && y1 == y2)
            {
               break;
            }
            moveTo(x1,y1);
            lineTo(x2,y2);
            moveTo(width - x1,y1);
            lineTo(width - x2,y2);
         }
      }
      var i_s = Math.ceil(this.width / 800);
      var j_s = Math.ceil(this.height / 600);
      this.net_mc.lineStyle(2,16776960,100);
      var i = 0;
      while(i < i_s)
      {
         this.net_mc.moveTo(0 + 800 * i,0);
         this.net_mc.lineTo(0 + 800 * i,this.height);
         i++;
      }
      var j = 0;
      while(j < j_s)
      {
         this.net_mc.moveTo(0,0 + 600 * j);
         this.net_mc.lineTo(this.width,0 + 600 * j);
         j++;
      }
   }
   function getNodeAtCrd(__crd)
   {
      var _loc3_ = new Object({x:-1,y:-1});
      var _loc2_ = {x:__crd.x,y:__crd.y};
      this.globalToLocal(_loc2_);
      _loc3_.x = Math.floor((_loc2_.y * 2 + _loc2_.x) / this.nodeWidth);
      _loc3_.y = Math.floor((_loc2_.y - _loc2_.x / 2) / this.nodeHeight) + this.xNodes;
      return this.mx_array[_loc3_.x + ":" + _loc3_.y];
   }
   function getCrdForNode(__n)
   {
      var _loc2_ = new Object({x:-1,y:-1});
      if(__n == undefined || __n.x == -1 || __n.y == -1)
      {
         return _loc2_;
      }
      _loc2_.x = (__n.x - __n.y + this.xNodes) * this.nodeWidth / 2;
      _loc2_.y = (__n.x + __n.y - this.xNodes + 1) * this.nodeHeight / 2;
      this.localToGlobal(_loc2_);
      return _loc2_;
   }
   function isNodeFree(__n)
   {
      if(__n == null || __n.x == -1 || __n.y == -1)
      {
         return false;
      }
      return this.mx_array[__n.x + ":" + __n.y].busy == false;
   }
   function isNodeFreeForObject(__n, __mc)
   {
      if(__n == null || __n.x == -1 || __n.y == -1 || __mc == null)
      {
         return false;
      }
      var _loc7_ = __mc.busy.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc7_)
      {
         if(this.isNodeFree({x:__n.x + __mc.busy[_loc2_].x,y:__n.y + __mc.busy[_loc2_].y}) == false)
         {
            return false;
         }
         _loc2_ = _loc2_ + 1;
      }
      return true;
   }
   function setNodeFree(__n, __clip, __bln)
   {
      if(__n == null || __n.x == -1 || __n.y == -1)
      {
         return false;
      }
      this.mx_array[__n.x + ":" + __n.y].busy = false;
      if(__bln)
      {
         this.mx_array[__n.x + ":" + __n.y].path = true;
      }
      delete this.busy_array[__n.x + ":" + __n.y];
      return true;
   }
   function setObjectBusy(__mc)
   {
      var _loc7_;
      var _loc2_;
      var _loc4_;
      if(__mc.busy != null && __mc.node != null)
      {
         _loc7_ = __mc.busy.length;
         _loc2_ = 0;
         while(_loc2_ < _loc7_)
         {
            _loc4_ = {x:__mc.node.x + __mc.busy[_loc2_].x,y:__mc.node.y + __mc.busy[_loc2_].y};
            this.setNodeBusy(_loc4_,__mc);
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function clearObjectBusy(__mc)
   {
      var _loc7_;
      var _loc2_;
      var _loc4_;
      if(__mc.busy != null && __mc.node != null)
      {
         _loc7_ = __mc.busy.length;
         _loc2_ = 0;
         while(_loc2_ < _loc7_)
         {
            _loc4_ = {x:__mc.node.x + __mc.busy[_loc2_].x,y:__mc.node.y + __mc.busy[_loc2_].y};
            this.setNodeFree(_loc4_,__mc);
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function setNodeBusy(__n, __clip, __obj, __bln)
   {
      if(__n == null || __n.x == -1 || __n.y == -1)
      {
         return false;
      }
      var _loc3_ = this.mx_array[__n.x + ":" + __n.y];
      if(__bln != null && __bln)
      {
         _loc3_.path = false;
      }
      _loc3_.busy = true;
      _loc3_.mc = __clip;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         _loc3_.objects = __obj != null ? __obj : true;
         this.busy_array[__n.x + ":" + __n.y] = _loc3_;
      }
      return true;
   }
   function getNodeBusy(Void)
   {
      return this.busy_array;
   }
   function clearNodeBusy(Void)
   {
      for(var _loc2_ in this.busy_array)
      {
         delete this.busy_array[_loc2_];
      }
   }
   function clearAllBusy(Void)
   {
      for(var _loc2_ in this.mx_array)
      {
         this.setNodeFree(this.mx_array[_loc2_]);
      }
   }
   function getRandomNode(__start, __end, __byPath)
   {
      var _loc10_ = Math.floor((__end.x - __start.x) / this.nodeWidth);
      var _loc9_ = Math.floor((__end.y - __start.y) / this.nodeHeight);
      var _loc5_ = 0;
      var _loc3_;
      var _loc2_;
      while(_loc5_ < 30)
      {
         _loc5_ = _loc5_ + 1;
         _loc3_ = {x:__start.x + this.nodeWidth * this.randRange(0,_loc10_),y:__start.y + this.nodeHeight * this.randRange(0,_loc9_)};
         _loc2_ = this.getNodeAtCrd(_loc3_);
         if(!(_loc2_ == null || _loc2_.x < 0))
         {
            if(this.owner.sType == "zone" || this.owner.sType == "game_room" || __byPath != null && __byPath)
            {
               if(_loc2_.path)
               {
                  return _loc2_;
               }
            }
            else if(this.isNodeFree(_loc2_))
            {
               return _loc2_;
            }
         }
      }
      return null;
   }
   function getRandNode(oFrom, oTo)
   {
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < 30)
      {
         _loc3_ = _loc3_ + 1;
         _loc2_ = this.getNodeAt({x:this.randRange(oFrom.x,oTo.y),y:this.randRange(oTo.y,oFrom.y)});
         if(_loc2_ != null)
         {
            if(_loc2_.path && !_loc2_.busy)
            {
               return _loc2_;
            }
         }
      }
      return null;
   }
   function resetForPathFinding(Void)
   {
      var _loc4_ = this.used_array.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_)
      {
         _loc2_ = this.used_array[_loc3_];
         _loc2_.closed = false;
         _loc2_.parent = null;
         _loc2_.d = 0;
         _loc2_.g = 0;
         _loc2_.h = 0;
         _loc2_.f = 0;
         _loc3_ = _loc3_ + 1;
      }
      this.used_array = new Array();
   }
   function getNodeAt(__p)
   {
      return this.mx_array[__p.x + ":" + __p.y];
   }
   function getNeighborsForNode(__n)
   {
      var _loc7_ = new Array();
      if(__n.g == 0)
      {
         this.used_array.push(__n);
      }
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.dirCnt)
      {
         _loc2_ = this.getNodeAt({x:__n.x + this.dir_array[_loc3_].x,y:__n.y + this.dir_array[_loc3_].y});
         if(_loc2_ != null)
         {
            if(this.isNodeFree(_loc2_))
            {
               if(_loc2_.g == 0)
               {
                  this.used_array.push(_loc2_);
               }
               _loc2_.d = this.dir_array[_loc3_].d;
               _loc7_.push(_loc2_);
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc7_;
   }
   function getAllNeighborsForNode(__n)
   {
      var _loc7_ = new Array();
      if(__n.g == 0)
      {
         this.used_array.push(__n);
      }
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.dirCnt)
      {
         _loc2_ = this.getNodeAt({x:__n.x + this.dir_array[_loc3_].x,y:__n.y + this.dir_array[_loc3_].y});
         if(_loc2_ != null)
         {
            if(_loc2_.g == 0)
            {
               this.used_array.push(_loc2_);
            }
            _loc2_.d = this.dir_array[_loc3_].d;
            _loc7_.push(_loc2_);
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc7_;
   }
   function getNeighbors(__n)
   {
      var _loc7_ = new Array();
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.dirCnt)
      {
         _loc3_ = this.getNodeAt({x:__n.x + this.dir_array[_loc2_].x,y:__n.y + this.dir_array[_loc2_].y});
         if(_loc3_ != null)
         {
            _loc7_.push(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc7_;
   }
   function getFreeNeighborsForNode(__n)
   {
      var _loc5_ = new Array();
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.dirCnt)
      {
         _loc3_ = this.mx_array[__n.x + this.dir_array[_loc2_].x + ":" + (__n.y + this.dir_array[_loc2_].y)];
         if(_loc3_ != null && !_loc3_.busy)
         {
            _loc5_.push(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc5_;
   }
   function getDistance(n1, n2)
   {
      var _loc4_ = 0;
      if(n1.x == n2.x && n1.y == n2.y)
      {
         return _loc4_;
      }
      var _loc5_ = Math.min(Math.abs(n1.x - n2.x),Math.abs(n1.y - n2.y));
      var _loc6_ = Math.abs(n1.x - n2.x) + Math.abs(n1.y - n2.y);
      var _loc7_ = !(_loc5_ == 0 || _loc6_ == 0) ? 0.5 : 0;
      _loc4_ = this.nodeDiag * _loc5_ + 1 * (_loc6_ - 2 * _loc5_) + _loc7_;
      return _loc4_;
   }
   function getCrdDistance(n1, n2)
   {
      if(n1 == null || n2 == null || n1.x == n2.x && n1.y == n2.y)
      {
         return {dx:0,dy:0};
      }
      var _loc4_ = Math.abs(n1.x - n2.x);
      var _loc3_ = Math.abs(n1.y - n2.y);
      return {dx:_loc4_,dy:_loc3_};
   }
   function clearPath(__n)
   {
      if(this.path_mc == null)
      {
         this.createEmptyMovieClip("path_mc",100);
      }
      else
      {
         this.path_mc.clear();
      }
   }
   function drawPath(__n, __c)
   {
      var _loc3_ = __c != null ? __c : 16711935;
      this.path_mc.lineStyle(3,_loc3_,50);
      var _loc2_ = this.getCrdForNode(__n);
      this.globalToLocal(_loc2_);
      this.path_mc.moveTo(_loc2_.x - 4,_loc2_.y);
      this.path_mc.lineTo(_loc2_.x + 4,_loc2_.y);
      this.path_mc.moveTo(_loc2_.x,_loc2_.y - 4);
      this.path_mc.lineTo(_loc2_.x,_loc2_.y + 4);
   }
   function fillNode(__n, __c)
   {
      if(this.path_mc == undefined)
      {
         this.createEmptyMovieClip("path_mc",100);
      }
      var crd = this.getCrdForNode(__n);
      this.globalToLocal(crd);
      with(this.path_mc)
      {
         lineStyle(0,__c,80);
         beginFill(__c,80);
         moveTo(crd.x - this.nodeWidth / 2,crd.y);
         lineTo(crd.x,crd.y - this.nodeHeight / 2);
         lineTo(crd.x + this.nodeWidth / 2,crd.y);
         lineTo(crd.x,crd.y + this.nodeHeight / 2);
         lineTo(crd.x - this.nodeWidth / 2,crd.y);
         endFill();
      }
   }
   function fillNodePart(__n, __c, __mc, _alp)
   {
      if(__mc == null)
      {
         return undefined;
      }
      if(_alp == null)
      {
         _alp = 100;
      }
      var crd = this.getCrdForNode(__n);
      this.globalToLocal(crd);
      crd.x -= __mc._x;
      crd.y -= __mc._y;
      with(__mc)
      {
         lineStyle(0,__c,100);
         beginFill(__c,_alp);
         moveTo(crd.x - this.nodeWidth / 2,crd.y);
         lineTo(crd.x,crd.y - this.nodeHeight / 2);
         lineTo(crd.x + this.nodeWidth / 2,crd.y);
         lineTo(crd.x,crd.y + this.nodeHeight / 2);
         lineTo(crd.x - this.nodeWidth / 2,crd.y);
         endFill();
      }
   }
   function clearNode(__n)
   {
      var crd = this.getCrdForNode(__n);
      this.globalToLocal(crd);
      with(this.path_mc)
      {
         lineStyle(0,0,0);
         beginFill(0,0);
         moveTo(crd.x - this.nodeWidth / 2,crd.y);
         lineTo(crd.x,crd.y - this.nodeHeight / 2);
         lineTo(crd.x + this.nodeWidth / 2,crd.y);
         lineTo(crd.x,crd.y + this.nodeHeight / 2);
         lineTo(crd.x - this.nodeWidth / 2,crd.y);
         endFill();
      }
   }
   function getXML(Void)
   {
      var _loc6_ = new XML();
      var _loc5_ = _loc6_.createElement("grid");
      _loc5_.attributes.w = this._width;
      _loc5_.attributes.h = this._height;
      _loc5_.attributes.nw = this.nodeWidth;
      _loc5_.attributes.nh = this.nodeHeight;
      _loc5_.attributes.x = this._x;
      _loc5_.attributes.y = this._y;
      _loc5_.attributes.layer = this.nLayer;
      var _loc4_ = 0;
      var _loc2_;
      var _loc3_;
      while(_loc4_ < this.yNodes)
      {
         _loc2_ = 0;
         while(_loc2_ < this.xNodes)
         {
            if(this.isNodeFree(new grid.CNode(_loc2_,_loc4_)) == false)
            {
               _loc3_ = _loc6_.createElement("node");
               _loc3_.attributes.x = _loc2_;
               _loc3_.attributes.y = _loc4_;
               _loc5_.appendChild(_loc3_);
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc6_.appendChild(_loc5_);
      return _loc6_;
   }
   function moveToNode(__mc, __n, __obj)
   {
      if(__mc == null || __n == null)
      {
         return undefined;
      }
      var _loc11_ = this.getCrdForNode(__n);
      var _loc7_;
      var _loc3_;
      var _loc5_;
      var _loc4_;
      if(_loc11_ != null)
      {
         __mc._parent.globalToLocal(_loc11_);
         __mc._x = _loc11_.x;
         __mc._y = _loc11_.y;
         if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
         {
            if(__mc.busy == null)
            {
               if(__mc.node != null)
               {
                  this.setNodeFree(__mc.node,__mc);
               }
               this.setNodeBusy(__n,__mc,__obj);
            }
            else
            {
               _loc7_ = __mc.busy.length;
               if(__mc.node != null)
               {
                  _loc3_ = 0;
                  while(_loc3_ < _loc7_)
                  {
                     _loc5_ = {x:__mc.node.x + __mc.busy[_loc3_].x,y:__mc.node.y + __mc.busy[_loc3_].y};
                     this.setNodeFree(_loc5_,__mc);
                     _loc3_ = _loc3_ + 1;
                  }
               }
               _loc3_ = 0;
               while(_loc3_ < _loc7_)
               {
                  _loc4_ = {x:__n.x + __mc.busy[_loc3_].x,y:__n.y + __mc.busy[_loc3_].y};
                  this.setNodeBusy(_loc4_,__mc,__obj);
                  _loc3_ = _loc3_ + 1;
               }
            }
         }
         __mc.node = __n;
         this.changeDepth(__mc);
      }
   }
   function getPathNearNode(__from, __to)
   {
      var _loc4_ = this.getFreeNeighborsForNode(__to);
      var _loc7_ = this.getNodeAt(__to);
      if(!_loc7_.busy)
      {
         _loc4_.unshift(_loc7_);
      }
      var _loc5_ = _loc4_.length;
      var _loc3_ = new Array();
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.pathFinder.getPath(__from,_loc4_[_loc2_]);
         if(_loc3_.length > 0)
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc3_;
   }
   function changeDepth(__mc)
   {
      if(__mc.node == null || __mc.node.x <= 0 || __mc.node.y <= 0)
      {
         return 0;
      }
      var _loc2_ = this.getDepthForNode(__mc.node);
      if(_loc2_ != null && _loc2_ > 0)
      {
         __mc.swapDepths(_loc2_);
      }
      return _loc2_;
   }
   function getDepthForNode(__node)
   {
      if(__node == null)
      {
         return 0;
      }
      var _loc3_ = this.START_DEPTH + (__node.y + __node.x) * this.Y_DEPTH + __node.x * this.X_DEPTH;
      return _loc3_;
   }
   function getHighestDepth(Void)
   {
      return this.getDepthForNode({x:this.SumCnt,y:this.SumCnt});
   }
   function startTracePaths(__crds)
   {
      CLogger.trace("Grid::startTracePaths:  arr=" + __crds.length + " t=" + getTimer());
      if(__crds == null)
      {
         return undefined;
      }
      this._bPathTraced = false;
      this.pathStart_array = __crds.slice();
      this.path_array = new Array();
      if(this.path_mc == null)
      {
         this.createEmptyMovieClip("path_mc",100);
      }
      this.path_mc.onEnterFrame = this.tracePath;
   }
   function tracePath(Void)
   {
      if(this._parent.path_array.length == 0)
      {
         if(this._parent.pathStart_array.length == 0)
         {
            CLogger.trace("========== Grid::tracePath is finished t=" + getTimer());
            this._parent.path_array = null;
            this._parent.onTracePathCompleted();
            this._parent._bPathTraced = true;
            this.onEnterFrame = null;
            return undefined;
         }
         CLogger.trace("========== Grid::tracePath start from x=" + this._parent.pathStart_array[0].x + " y=" + this._parent.pathStart_array[0].y + "  t=" + getTimer());
         this._parent.path_array.push(this._parent.getNodeAt(this._parent.pathStart_array.shift()));
      }
      var _loc6_ = this._parent.path_array.splice(0);
      var _loc5_;
      var _loc3_;
      var _loc4_;
      var _loc2_;
      while(_loc6_.length > 0)
      {
         _loc5_ = _loc6_.shift();
         _loc5_.path = true;
         _loc3_ = this._parent.getFreeNeighborsForNode(_loc5_);
         _loc4_ = _loc3_.length;
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            if(_loc3_[_loc2_].path == false)
            {
               _loc3_[_loc2_].path = true;
               this._parent.path_array.push(_loc3_[_loc2_]);
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function onTracePathCompleted(Void)
   {
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}
