class ScissorsClasses.EnemyEdge extends MovieClip
{
   var CurrentAddr;
   var Vx;
   var Vy;
   var bEdge;
   var bStop;
   var cnt;
   var nextP;
   var onEnterFrame;
   var rApp;
   var speed;
   function EnemyEdge()
   {
      super();
   }
   function init()
   {
      this.bStop = false;
      this.speed = Math.round(this.rApp.oLevel.nGridSize / this.speed);
      if(this.speed < 1)
      {
         this.speed = 1;
      }
      this._x = this.CurrentAddr.p0.x;
      this._y = this.CurrentAddr.p0.y;
      this.moveCrawlers();
   }
   function IsEdge(o)
   {
      if(o.flag != 1)
      {
         return false;
      }
      var _loc2_ = o.aNeigh;
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if(_loc2_[_loc1_].flag != 1)
         {
            return true;
         }
         _loc1_ = _loc1_ + 1;
      }
      return false;
   }
   function moveCrawlers()
   {
      if(this.bStop)
      {
         return undefined;
      }
      this.nextP = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + this.Vx + "_" + (this.CurrentAddr.j + this.Vy));
      this.bEdge = this.IsEdge(this.nextP);
      var _loc3_;
      var _loc2_;
      if(!this.bEdge)
      {
         _loc3_ = this.Vx;
         this.Vx = - this.Vy;
         this.Vy = _loc3_;
         _loc2_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + this.Vx + "_" + (this.CurrentAddr.j + this.Vy));
         this.bEdge = this.IsEdge(_loc2_);
         if(!this.bEdge)
         {
            this.Vx *= -1;
            this.Vy *= -1;
            _loc2_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + this.Vx + "_" + (this.CurrentAddr.j + this.Vy));
         }
         if(!this.IsEdge(_loc2_))
         {
            this.KillMe();
         }
         this.nextP = _loc2_;
      }
      this.stepTo(this.CurrentAddr,this.nextP,this.speed);
   }
   function stepTo(prP, ntP, nFr)
   {
      var deltaX = (ntP.p0.x - prP.p0.x) / nFr;
      var deltaY = (ntP.p0.y - prP.p0.y) / nFr;
      deltaX = UtilsClasses.Utils.roundTo(deltaX,10);
      deltaY = UtilsClasses.Utils.roundTo(deltaY,10);
      var _this = this;
      this.cnt = 0;
      this._rotation = 90 + Math.atan(this.Vy / this.Vx) * 57.29577951308232;
      if(this.Vx < 0)
      {
         this._rotation -= 180;
      }
      this.onEnterFrame = function()
      {
         var _loc2_;
         if(this.cnt == nFr - 1)
         {
            delete this.onEnterFrame;
            _this.prevP = this.CurrentAddr;
            this.CurrentAddr = ntP;
            if(this.CurrentAddr == this.rApp.root.Qix.CurrentAddr)
            {
               this.rApp.root.Qix.killQix();
            }
            _loc2_ = _this.rApp.oLevel.oBoardCreator.getCenterNode(ntP);
            this._x = _loc2_.cenX;
            this._y = _loc2_.cenY;
            this.cnt = 0;
            _this.moveCrawlers();
         }
         else
         {
            this._x += deltaX;
            this._y += deltaY;
            this.cnt++;
         }
      };
   }
   function getNeghb(oPoint)
   {
      var _loc4_ = new Array({x:1,y:0},{x:0,y:1},{x:-1,y:0},{x:0,y:-1},{x:1,y:1},{x:1,y:-1},{x:-1,y:1},{x:-1,y:-1});
      var _loc6_ = [];
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = this.rApp.oLevel.oBoardCreator.aGrid[oPoint.i + _loc4_[_loc2_].x + "_" + (oPoint.j + _loc4_[_loc2_].y)];
         if(_loc3_ != null)
         {
            _loc3_.d = _loc2_ >= 5 ? 1 : -1;
            _loc6_.push(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc6_;
   }
   function KillMe()
   {
      this.removeMovieClip();
   }
   function StopWalk()
   {
      this.bStop = true;
   }
   function StartWalk()
   {
      this.bStop = false;
      this.moveCrawlers();
   }
}
