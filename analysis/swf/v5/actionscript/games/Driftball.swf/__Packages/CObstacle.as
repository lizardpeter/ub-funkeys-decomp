class CObstacle extends CComponent
{
   var _name;
   var _parent;
   var _rotation;
   var _x;
   var _xscale;
   var _y;
   var _yscale;
   var arrObs2X;
   var arrObs2Y;
   var arrObsDist;
   var arrObsPhant;
   var arrObsX;
   var arrObsY;
   var arrReflectance;
   var arrSNX;
   var arrSNY;
   var arrSX;
   var arrSY;
   var createEmptyMovieClip;
   var getNextHighestDepth;
   var globalToLocal;
   var hitTest;
   var localToGlobal;
   var mcAnchor;
   var mcDoor;
   var mcDumb;
   var mcHitAnimation;
   var newX;
   var newY;
   var oldX;
   var oldY;
   var YReflectance = 0.7;
   var XReflectance = 1;
   var ySpeedThreshold = 0.7;
   var blnCheck = true;
   var blnHitCheck = false;
   var rotAngSin = null;
   var rotAngCos = null;
   var scaleFactor = this._xscale / 100;
   var rotAng = null;
   var anchorX = null;
   var anchorY = null;
   var nodeCnt = 0;
   var useTerminalNodes = false;
   var useNumeration = false;
   var blnAuxNodeCheck = false;
   function CObstacle()
   {
      super();
      this.arrObsX = new Array();
      this.arrObsY = new Array();
      this.arrObsPhant = new Array();
      this.arrObs2X = new Array();
      this.arrObs2Y = new Array();
      this.arrObsDist = new Array();
      this.arrSX = new Array();
      this.arrSY = new Array();
      this.arrSNX = new Array();
      this.arrSNY = new Array();
      this.arrReflectance = new Array();
      var _loc11_;
      var _loc14_;
      var _loc4_;
      var _loc17_;
      var _loc18_;
      var _loc3_;
      var _loc10_ = null;
      var _loc24_;
      var _loc23_ = true;
      var _loc20_ = false;
      this._parent.arrComponents.push(this);
      this._parent.arrComponentTypes.push("Obstacle");
      this._parent.arrObstacles.push(this);
      this.anchorX = this.mcAnchor._x;
      this.anchorY = this.mcAnchor._y;
      var _loc21_ = {x:this.anchorX,y:this.anchorY};
      var _loc31_ = {x:0,y:0};
      var _loc32_ = {x:0,y:0};
      this.localToGlobal(_loc21_);
      _loc4_ = _loc21_.x;
      while(this.hitTest(_loc4_,_loc21_.y,false))
      {
         _loc4_ = _loc4_ + 1;
      }
      _loc32_.x = _loc4_ + this._parent.ballR + 3;
      _loc4_ = _loc21_.x;
      while(this.hitTest(_loc4_,_loc21_.y,false))
      {
         _loc4_ = _loc4_ - 1;
      }
      _loc31_.x = _loc4_ - this._parent.ballR - 3;
      _loc4_ = _loc21_.y;
      while(this.hitTest(_loc21_.x,_loc4_,false))
      {
         _loc4_ = _loc4_ + 1;
      }
      _loc32_.y = _loc4_ + this._parent.ballR + 3;
      _loc4_ = _loc21_.y;
      while(this.hitTest(_loc21_.x,_loc4_,false))
      {
         _loc4_ = _loc4_ - 1;
      }
      _loc31_.y = _loc4_ - this._parent.ballR - 3;
      this.globalToLocal(_loc31_);
      this.globalToLocal(_loc32_);
      var _loc33_ = this._name;
      this.mcAnchor.swapDepths(1000);
      this.mcAnchor.removeMovieClip();
      this.useTerminalNodes = false;
      for(_loc3_ in this)
      {
         if(typeof this[_loc3_] == "movieclip" && (this[_loc3_].mcTAnchor._alpha > 0 || this[_loc3_].mcAnchor._alpha > 0))
         {
            if(this[_loc3_].mcTAnchor._alpha > 0 && !this.useTerminalNodes)
            {
               this.useTerminalNodes = true;
               this.arrObsX[0] = this[_loc3_]._x;
               this.arrObsY[0] = this[_loc3_]._y;
               if(this[_loc3_].mcNode._alpha > 0)
               {
                  this.arrObsPhant[0] = true;
               }
               else
               {
                  this.arrObsPhant[0] = false;
               }
               _loc17_ = this[_loc3_]._x;
               _loc18_ = this[_loc3_]._y;
               _loc14_ = this[_loc3_];
            }
            this.nodeCnt = this.nodeCnt + 1;
         }
         if(typeof this[_loc3_] == "movieclip" && (Number(this[_loc3_]._name.substr(0,1)) < 10 || Number(this[_loc3_]._name.substr(1,2)) < 10))
         {
            this.useNumeration = true;
            break;
         }
      }
      var _loc22_;
      var _loc8_;
      var _loc9_;
      var _loc7_;
      var _loc6_;
      var _loc26_;
      var _loc27_;
      if(this.useNumeration)
      {
         _loc4_ = 0;
         _loc20_ = true;
         while(_loc20_)
         {
            _loc20_ = false;
            for(_loc3_ in this)
            {
               if(typeof this[_loc3_] == "movieclip" && (this[_loc3_].mcAnchor._alpha > 0 || this[_loc3_].mcTAnchor._alpha > 0 || this[_loc3_].mcNode._alpha > 0))
               {
                  if(Number(this[_loc3_]._name.substr(0,1)) < 10)
                  {
                     _loc9_ = this[_loc3_]._name;
                  }
                  else
                  {
                     _loc9_ = this[_loc3_]._name.substr(1,this[_loc3_]._name.length - 1);
                  }
                  _loc8_ = 0;
                  while(_loc8_ < _loc9_.length)
                  {
                     if(_loc9_.substr(_loc8_,1) == "_")
                     {
                        break;
                     }
                     _loc8_ = _loc8_ + 1;
                  }
                  _loc22_ = Number(_loc9_.substr(0,_loc8_));
                  if(_loc22_ == _loc4_)
                  {
                     this.arrObsX[_loc4_] = this[_loc3_]._x;
                     this.arrObsY[_loc4_] = this[_loc3_]._y;
                     if(this[_loc3_].mcNode._alpha > 0)
                     {
                        this.arrObsPhant[_loc4_] = true;
                     }
                     else
                     {
                        this.arrObsPhant[_loc4_] = false;
                     }
                     this[_loc3_].swapDepths(this.getNextHighestDepth());
                     this[_loc3_].removeMovieClip();
                     if(_loc8_ < _loc9_.length)
                     {
                        _loc7_ = _loc9_.substr(_loc8_ + 1,_loc9_.length - (_loc8_ + 1));
                        _loc6_ = 0;
                        while(_loc6_ < _loc7_.length)
                        {
                           if(_loc7_.charAt(_loc6_) == "_")
                           {
                              _loc7_ = _loc7_.substr(0,_loc6_) + "." + _loc7_.substr(_loc6_ + 1,_loc7_.length - (_loc6_ + 1));
                           }
                           _loc6_ = _loc6_ + 1;
                        }
                        this.arrReflectance[_loc4_] = Number(_loc7_);
                     }
                     else
                     {
                        this.arrReflectance[_loc4_] = 1;
                     }
                     _loc20_ = true;
                  }
               }
            }
            _loc4_ = _loc4_ + 1;
         }
         this.arrObsX[this.arrObsX.length] = this.arrObsX[0];
         this.arrObsY[this.arrObsY.length] = this.arrObsY[0];
      }
      else
      {
         while(!_loc20_)
         {
            _loc4_ = 0;
            for(_loc3_ in this)
            {
               if(typeof this[_loc3_] == "movieclip" && (this[_loc3_].mcAnchor._alpha > 0 || this[_loc3_].mcTAnchor._alpha > 0 || this[_loc3_].mcNode._alpha > 0))
               {
                  if(_loc23_ && !this.useTerminalNodes)
                  {
                     _loc23_ = false;
                     this.arrObsX[0] = this[_loc3_]._x;
                     this.arrObsY[0] = this[_loc3_]._y;
                     if(this[_loc3_].mcNode._alpha > 0)
                     {
                        this.arrObsPhant[0] = true;
                     }
                     else
                     {
                        this.arrObsPhant[0] = false;
                     }
                     _loc17_ = this[_loc3_]._x;
                     _loc18_ = this[_loc3_]._y;
                     _loc14_ = this[_loc3_];
                  }
                  else
                  {
                     if(this.arrObsX.length == 1 && this.useTerminalNodes && this[_loc3_] == _loc14_)
                     {
                        continue;
                     }
                     if(_loc10_ == null)
                     {
                        if(!(this.arrObsX.length < this.nodeCnt && this[_loc3_] == _loc14_) && !(this.arrObsX.length < this.nodeCnt - 1 && this.useTerminalNodes && this[_loc3_].mcTAnchor._alpha > 0))
                        {
                           _loc10_ = this._parent.sqr(this[_loc3_]._x - _loc17_) + this._parent.sqr(this[_loc3_]._y - _loc18_);
                           if(_loc10_ == 0)
                           {
                              _loc10_ = null;
                           }
                           else
                           {
                              _loc11_ = this[_loc3_];
                           }
                        }
                        else
                        {
                           _loc26_ = _loc4_;
                           _loc27_ = this[_loc3_];
                        }
                     }
                     else
                     {
                        _loc24_ = this._parent.sqr(this[_loc3_]._x - _loc17_) + this._parent.sqr(this[_loc3_]._y - _loc18_);
                        if(_loc24_ < _loc10_)
                        {
                           if(!(this.arrObsX.length < this.nodeCnt && this[_loc3_] == _loc14_) && !(this.arrObsX.length < this.nodeCnt - 1 && this.useTerminalNodes && this[_loc3_].mcTAnchor._alpha > 0))
                           {
                              _loc11_ = this[_loc3_];
                              _loc10_ = _loc24_;
                           }
                        }
                     }
                  }
                  _loc4_ = _loc4_ + 1;
               }
            }
            if(_loc4_ == 0)
            {
               trace("Coincidence failed in obstacle " + this._name);
               break;
            }
            if(_loc11_ == _loc14_ || this.useTerminalNodes && _loc11_.mcTAnchor._alpha > 0)
            {
               _loc20_ = true;
            }
            this.arrObsX[this.arrObsX.length] = _loc11_._x;
            this.arrObsY[this.arrObsY.length] = _loc11_._y;
            if(_loc11_.mcNode._alpha > 0)
            {
               this.arrObsPhant[this.arrObsPhant.length] = true;
            }
            else
            {
               this.arrObsPhant[this.arrObsPhant.length] = false;
            }
            _loc17_ = _loc11_._x;
            _loc18_ = _loc11_._y;
            _loc11_.swapDepths(2000);
            _loc11_.removeMovieClip();
            this.arrObsDist[this.arrObsDist.length] = Math.sqrt(_loc10_);
            _loc10_ = null;
         }
      }
      if(this.useTerminalNodes)
      {
         _loc14_.swapDepths(2000);
         _loc14_.removeMovieClip();
         this.arrObsX.push(this.arrObsX[0]);
         this.arrObsY.push(this.arrObsY[0]);
      }
      this.createEmptyMovieClip("mcDumb",this.getNextHighestDepth());
      this.mcDumb._x = _loc31_.x;
      this.mcDumb._y = _loc31_.y;
      this.mcDumb._visible = false;
      this.mcDumb.lineStyle(1);
      this.mcDumb.beginFill(16711680,100);
      this.mcDumb.moveTo(0,0);
      this.mcDumb.lineTo(_loc32_.x - _loc31_.x,0);
      this.mcDumb.lineTo(_loc32_.x - _loc31_.x,_loc32_.y - _loc31_.y);
      this.mcDumb.lineTo(0,_loc32_.y - _loc31_.y);
      this.mcDumb.lineTo(0,0);
      this.mcDumb.endFill();
      var _loc25_;
      var _loc15_;
      var _loc29_;
      var _loc30_;
      this.arrObsX[this.arrObsX.length] = this.arrObsX[1];
      this.arrObsY[this.arrObsY.length] = this.arrObsY[1];
      _loc4_ = 1;
      var _loc28_;
      while(_loc4_ < this.arrObsX.length - 1)
      {
         _loc29_ = this._parent.horAzim(this.arrObsX[_loc4_ - 1],this.arrObsY[_loc4_ - 1],this.arrObsX[_loc4_],this.arrObsY[_loc4_]);
         _loc25_ = this._parent.horAzim(this.arrObsX[_loc4_ + 1],this.arrObsY[_loc4_ + 1],this.arrObsX[_loc4_],this.arrObsY[_loc4_]);
         if(this.useTerminalNodes && (_loc4_ == this.arrObsX.length - 2 || _loc4_ == this.arrObsX.length - 3))
         {
            if(_loc4_ == this.arrObsX.length - 2)
            {
               _loc15_ = _loc25_ + 1.5707963267948966;
            }
            if(_loc4_ == this.arrObsX.length - 3)
            {
               _loc15_ = _loc29_ + 1.5707963267948966;
            }
            _loc24_ = this._parent.ballR;
         }
         else
         {
            _loc15_ = (_loc25_ + _loc29_) / 2;
            _loc24_ = Math.abs(this._parent.ballR / Math.sin(Math.abs(_loc15_ - _loc25_)));
         }
         _loc30_ = this._parent.horAzim(this.anchorX,this.anchorY,this.arrObsX[_loc4_],this.arrObsY[_loc4_]);
         _loc28_ = Math.abs(_loc30_ - _loc15_);
         if(_loc28_ < 1.5707963267948966 || _loc28_ > 4.71238898038469)
         {
            _loc15_ += 3.141592653589793;
            _loc15_ %= 6.283185307179586;
         }
         this.arrObs2X[_loc4_] = this.arrObsX[_loc4_] + _loc24_ * Math.cos(_loc15_) / this._xscale * 100 + random(10000) / 200000 - 0.025;
         this.arrObs2Y[_loc4_] = this.arrObsY[_loc4_] - _loc24_ * Math.sin(_loc15_) / this._yscale * 100 + random(10000) / 200000 - 0.025;
         _loc4_ = _loc4_ + 1;
      }
      this.arrObs2X[0] = this.arrObs2X[this.arrObs2X.length - 1];
      this.arrObs2X.pop();
      this.arrObs2Y[0] = this.arrObs2Y[this.arrObs2Y.length - 1];
      this.arrObs2Y.pop();
      var _loc5_;
      var _loc19_;
      var _loc13_;
      var _loc12_;
      var _loc16_;
      _loc19_ = this.arrObs2X.length;
      _loc4_ = 0;
      while(_loc4_ < _loc19_)
      {
         this.arrSX[_loc4_] = this.arrObs2X[_loc4_];
         this.arrSY[_loc4_] = this.arrObs2Y[_loc4_];
         this.arrSNX[_loc4_] = _loc4_;
         this.arrSNY[_loc4_] = _loc4_;
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      while(_loc4_ < _loc19_ - 1)
      {
         _loc13_ = this.arrSX[_loc4_];
         _loc12_ = _loc4_;
         _loc5_ = _loc4_ + 1;
         while(_loc5_ < _loc19_)
         {
            if(this.arrSX[_loc5_] < _loc13_)
            {
               _loc13_ = this.arrSX[_loc5_];
               _loc12_ = _loc5_;
            }
            _loc5_ = _loc5_ + 1;
         }
         _loc16_ = this.arrSX[_loc4_];
         this.arrSX[_loc4_] = _loc13_;
         this.arrSX[_loc12_] = _loc16_;
         _loc16_ = this.arrSNX[_loc4_];
         this.arrSNX[_loc4_] = this.arrSNX[_loc12_];
         this.arrSNX[_loc12_] = _loc16_;
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      while(_loc4_ < _loc19_ - 1)
      {
         _loc13_ = this.arrSY[_loc4_];
         _loc12_ = _loc4_;
         _loc5_ = _loc4_ + 1;
         while(_loc5_ < _loc19_)
         {
            if(this.arrSY[_loc5_] < _loc13_)
            {
               _loc13_ = this.arrSY[_loc5_];
               _loc12_ = _loc5_;
            }
            _loc5_ = _loc5_ + 1;
         }
         _loc16_ = this.arrSY[_loc4_];
         this.arrSY[_loc4_] = _loc13_;
         this.arrSY[_loc12_] = _loc16_;
         _loc16_ = this.arrSNY[_loc4_];
         this.arrSNY[_loc4_] = this.arrSNY[_loc12_];
         this.arrSNY[_loc12_] = _loc16_;
         _loc4_ = _loc4_ + 1;
      }
   }
   function check(obj)
   {
      var _loc20_;
      var _loc18_;
      var _loc21_;
      var _loc2_;
      var _loc25_;
      var _loc23_;
      var _loc22_;
      var _loc17_;
      var _loc24_;
      var _loc19_;
      var _loc3_;
      if(obj.location != this.location || !this.blnEnabled)
      {
         return false;
      }
      this.rotAng = this._rotation * 3.141592653589793 / 180;
      this.rotAngSin = Math.sin(this.rotAng);
      this.rotAngCos = Math.cos(this.rotAng);
      var _loc12_ = {x:obj.oldX,y:obj.oldY};
      if(this._parent.blnNudgeStart)
      {
         trace("nudge correct");
         if(this._parent.blnLeftNudge)
         {
            _loc12_.x -= this._parent.XNudgeAmp;
         }
         else
         {
            _loc12_.x += this._parent.XNudgeAmp;
         }
         _loc12_.y -= this._parent.YNudgeAmp;
      }
      this.oldX = (obj.oldX - this._x) / this.scaleFactor * this.rotAngCos + (obj.oldY - this._y) / this.scaleFactor * this.rotAngSin;
      this.oldY = (obj.oldY - this._y) / this.scaleFactor * this.rotAngCos - (obj.oldX - this._x) / this.scaleFactor * this.rotAngSin;
      _loc12_.x = obj.x;
      _loc12_.y = obj.y;
      if(this._parent.blnNudgeStart)
      {
         trace("nudge correct");
         if(this._parent.blnLeftNudge)
         {
            _loc12_.x -= this._parent.XNudgeAmp;
         }
         else
         {
            _loc12_.x += this._parent.XNudgeAmp;
         }
         _loc12_.y -= this._parent.YNudgeAmp;
      }
      this.newX = (obj.x - this._x) / this.scaleFactor * this.rotAngCos + (obj.y - this._y) / this.scaleFactor * this.rotAngSin;
      this.newY = (obj.y - this._y) / this.scaleFactor * this.rotAngCos - (obj.x - this._x) / this.scaleFactor * this.rotAngSin;
      if(this.oldX == this.newX)
      {
         this.newX = this.oldX + 0.7 * obj.vX;
      }
      if(this.oldY == this.newY)
      {
         this.newY = this.oldY + 0.7 * obj.vY;
      }
      var _loc6_;
      var _loc11_;
      var _loc13_ = new Array();
      var _loc15_ = new Array();
      var _loc4_;
      _loc4_ = this._parent.sqr(this.arrObs2X[0] - this.oldX) + this._parent.sqr(this.arrObs2Y[0] - this.oldY);
      var _loc8_ = 0;
      _loc2_ = 1;
      while(_loc2_ < this.arrObs2X.length)
      {
         _loc3_ = this._parent.sqr(this.arrObs2X[_loc2_] - this.oldX) + this._parent.sqr(this.arrObs2Y[_loc2_] - this.oldY);
         if(_loc3_ < _loc4_)
         {
            _loc4_ = _loc3_;
            _loc8_ = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc6_ = _loc8_;
      _loc4_ = this._parent.sqr(this.arrObs2X[0] - this.newX) + this._parent.sqr(this.arrObs2Y[0] - this.newY);
      _loc8_ = 0;
      _loc2_ = 1;
      while(_loc2_ < this.arrObs2X.length)
      {
         _loc3_ = this._parent.sqr(this.arrObs2X[_loc2_] - this.newX) + this._parent.sqr(this.arrObs2Y[_loc2_] - this.newY);
         if(_loc3_ < _loc4_)
         {
            _loc4_ = _loc3_;
            _loc8_ = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc11_ = _loc8_;
      var _loc9_ = _loc11_ - 1;
      if(_loc9_ < 0)
      {
         _loc9_ = this.arrObs2X.length - 1;
      }
      var _loc10_ = _loc11_ + 1;
      if(_loc10_ > this.arrObs2X.length - 1)
      {
         _loc10_ = 0;
      }
      var _loc5_ = new Array(_loc9_,_loc11_,_loc10_,_loc11_,_loc9_);
      if(!(this.useTerminalNodes && _loc11_ == 0))
      {
         if(this.reflect(_loc9_,_loc11_,obj))
         {
            return true;
         }
      }
      if(!(this.useTerminalNodes && _loc11_ == this.arrObs2X.length - 1))
      {
         if(this.reflect(_loc10_,_loc11_,obj))
         {
            return true;
         }
      }
      _loc9_ = _loc6_ - 1;
      if(_loc9_ < 0)
      {
         _loc9_ = this.arrObs2X.length - 1;
      }
      _loc10_ = _loc6_ + 1;
      if(_loc10_ > this.arrObs2X.length - 1)
      {
         _loc10_ = 0;
      }
      if(!(this.useTerminalNodes && _loc6_ == 0))
      {
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(_loc9_ == _loc5_[_loc2_] && _loc6_ == _loc5_[_loc2_ + 1])
            {
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
         if(_loc2_ == 4)
         {
            if(this.reflect(_loc9_,_loc6_,obj))
            {
               return true;
            }
         }
      }
      if(!(this.useTerminalNodes && _loc6_ == this.arrObs2X.length - 1))
      {
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(_loc10_ == _loc5_[_loc2_] && _loc6_ == _loc5_[_loc2_ + 1])
            {
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
         if(_loc2_ == 4)
         {
            if(this.reflect(_loc10_,_loc6_,obj))
            {
               return true;
            }
         }
      }
      return false;
   }
   function reflect(v1, v2, obj)
   {
      if(this.arrObsPhant[v1] || this.arrObsPhant[v2])
      {
         return false;
      }
      var _loc12_;
      var _loc17_;
      var _loc13_;
      var _loc21_;
      if(this.arrObs2X[v1] < this.arrObs2X[v2])
      {
         _loc12_ = this.arrObs2X[v1];
         _loc17_ = this.arrObs2Y[v1];
         _loc13_ = this.arrObs2X[v2];
         _loc21_ = this.arrObs2Y[v2];
      }
      else
      {
         _loc12_ = this.arrObs2X[v2];
         _loc17_ = this.arrObs2Y[v2];
         _loc13_ = this.arrObs2X[v1];
         _loc21_ = this.arrObs2Y[v1];
      }
      var _loc22_;
      var _loc27_;
      var _loc24_;
      var _loc33_;
      if(this.oldX < this.newX)
      {
         _loc22_ = this.oldX;
         _loc27_ = this.oldY;
         _loc24_ = this.newX;
         _loc33_ = this.newY;
      }
      else
      {
         _loc22_ = this.newX;
         _loc27_ = this.newY;
         _loc24_ = this.oldX;
         _loc33_ = this.oldY;
      }
      var _loc20_ = (_loc21_ - _loc17_) / (_loc13_ - _loc12_);
      var _loc30_ = _loc17_ - _loc12_ * _loc20_;
      var _loc32_ = (_loc33_ - _loc27_) / (_loc24_ - _loc22_);
      var _loc35_ = _loc27_ - _loc22_ * _loc32_;
      var _loc3_ = (_loc35_ - _loc30_) / (_loc20_ - _loc32_);
      var _loc7_ = _loc20_ * _loc3_ + _loc30_;
      var _loc8_ = this._parent.horAzim(_loc13_,_loc21_,_loc12_,_loc17_);
      var _loc11_ = this._parent.horAzim(obj.vX,obj.vY,0,0) - _loc8_ + this.rotAng;
      var _loc41_ = Math.sin(_loc11_);
      var _loc38_;
      var _loc34_;
      var _loc37_;
      var _loc39_;
      var _loc18_;
      var _loc2_;
      var _loc40_;
      var _loc29_;
      var _loc36_;
      var _loc15_;
      var _loc23_;
      var _loc14_;
      var _loc19_;
      var _loc10_;
      var _loc16_;
      var _loc28_;
      var _loc31_;
      var _loc25_;
      var _loc26_;
      var _loc9_;
      if(_loc12_ <= _loc3_ && _loc13_ >= _loc3_ && _loc22_ - 0.05 <= _loc3_ && _loc24_ + 0.05 >= _loc3_)
      {
         if(this.arrObs2Y[v1] < this.arrObs2Y[v2])
         {
            _loc38_ = this.arrObs2Y[v1];
            _loc34_ = this.arrObs2Y[v2];
         }
         else
         {
            _loc38_ = this.arrObs2Y[v2];
            _loc34_ = this.arrObs2Y[v1];
         }
         if(this.oldY < this.newY)
         {
            _loc37_ = this.oldY;
            _loc39_ = this.newY;
         }
         else
         {
            _loc37_ = this.newY;
            _loc39_ = this.oldY;
         }
         if(_loc38_ <= _loc7_ && _loc34_ >= _loc7_ && _loc37_ - 0.05 <= _loc7_ && _loc39_ + 0.05 >= _loc7_)
         {
            _loc8_ = this._parent.horAzim(_loc13_,_loc21_,_loc12_,_loc17_);
            _loc18_ = this._parent.horAzim(this.anchorX,this.anchorY,_loc3_,_loc7_) - _loc8_;
            _loc2_ = Math.sqrt(this._parent.sqr(this.anchorX - _loc3_) + this._parent.sqr(this.anchorY - _loc7_));
            _loc40_ = _loc2_ * Math.cos(_loc18_);
            _loc29_ = _loc2_ * Math.sin(_loc18_);
            _loc18_ = this._parent.horAzim(this.oldX,this.oldY,_loc3_,_loc7_) - _loc8_;
            _loc2_ = Math.sqrt(this._parent.sqr(this.oldX - _loc3_) + this._parent.sqr(this.oldY - _loc7_));
            _loc36_ = _loc2_ * Math.sin(_loc18_);
            _loc11_ = this._parent.horAzim(obj.vX,obj.vY,0,0) - _loc8_ + this.rotAng;
            _loc41_ = Math.sin(_loc11_);
            if(_loc29_ * _loc36_ <= 0)
            {
               _loc15_ = 1;
               if(this.useNumeration)
               {
                  if(v1 == v2 + 1)
                  {
                     _loc15_ = this.arrReflectance[v2];
                  }
                  else if(v2 == v1 + 1)
                  {
                     _loc15_ = this.arrReflectance[v1];
                  }
                  else
                  {
                     _loc15_ = this.arrReflectance[v2 <= v1 ? v1 : v2];
                  }
               }
               _loc2_ = Math.sqrt(this._parent.sqr(obj.vX) + this._parent.sqr(obj.vY));
               _loc23_ = _loc2_ * Math.cos(_loc11_);
               _loc14_ = _loc2_ * Math.sin(_loc11_);
               if(Math.abs(_loc14_) > this.ySpeedThreshold)
               {
                  this._parent.addScore(this,this.activateScore * this.scoreMultiplier);
               }
               _loc14_ *= (- this.YReflectance) * _loc15_;
               _loc23_ *= this.XReflectance;
               _loc11_ = this._parent.horAzim(_loc23_,- _loc14_,0,0) + _loc8_ - this.rotAng;
               _loc2_ = Math.sqrt(this._parent.sqr(_loc23_) + this._parent.sqr(_loc14_));
               obj.vX = _loc2_ * Math.cos(_loc11_);
               obj.vY = (- _loc2_) * Math.sin(_loc11_);
               _loc19_ = this._parent.horAzim(this.newX,this.newY,_loc3_,_loc7_) - _loc8_;
               _loc2_ = Math.sqrt(this._parent.sqr(this.newX - _loc3_) + this._parent.sqr(this.newY - _loc7_));
               _loc10_ = _loc2_ * Math.cos(_loc19_);
               _loc16_ = 0.13;
               if(_loc16_ * _loc29_ > 0)
               {
                  _loc16_ *= -1;
               }
               _loc28_ = (_loc13_ - _loc3_) / Math.cos(_loc8_);
               _loc31_ = (_loc12_ - _loc3_) / Math.cos(_loc8_);
               if(_loc10_ < _loc31_)
               {
                  _loc10_ = _loc31_;
               }
               if(_loc10_ > _loc28_)
               {
                  _loc10_ = _loc28_;
               }
               _loc19_ = this._parent.horAzim(_loc10_,- _loc16_,0,0) + _loc8_;
               _loc2_ = Math.sqrt(this._parent.sqr(_loc10_) + this._parent.sqr(_loc16_));
               _loc25_ = _loc2_ * Math.cos(_loc19_) + _loc3_;
               _loc26_ = _loc7_ - _loc2_ * Math.sin(_loc19_);
               obj.x = this._x + _loc25_ * this.scaleFactor * this.rotAngCos - _loc26_ * this.scaleFactor * this.rotAngSin;
               obj.y = this._y + _loc25_ * this.scaleFactor * this.rotAngSin + _loc26_ * this.scaleFactor * this.rotAngCos;
               _loc9_ = Math.abs(_loc14_) / this._parent.absMaxSpeed * 250;
               _loc9_ = _loc9_ <= 100 ? _loc9_ : 100;
               if(this.sound == undefined)
               {
                  if(this.constantSound)
                  {
                     this._parent.deffaultSound.start(0,1);
                  }
                  else if(_loc9_ > 4)
                  {
                     this._parent.playSound(this._parent.deffaultSound,0,1,_loc9_);
                  }
               }
               else if(_loc9_ > 2.5)
               {
                  if(this.constantSound)
                  {
                     this.sound.stop();
                     this.sound.start(0,1);
                  }
                  else
                  {
                     this._parent.playSound(this.sound,0,1,_loc9_);
                  }
               }
               if(this._parent.blnNudgeStart)
               {
                  if(this._parent.blnLeftNudge)
                  {
                     obj.x += this._parent.XNudgeAmp;
                  }
                  else
                  {
                     obj.x -= this._parent.XNudgeAmp;
                  }
                  obj.y += this._parent.YNudgeAmp;
               }
               return true;
            }
            this.mcDoor.play();
         }
      }
      return false;
   }
   function activate(obj)
   {
      this._parent[this._name + "Hit"](obj);
      this.mcHitAnimation.play();
   }
}
