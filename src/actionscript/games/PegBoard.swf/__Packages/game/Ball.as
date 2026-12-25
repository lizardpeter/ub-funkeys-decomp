class game.Ball extends MovieClip
{
   var nMultiplier = 1;
   var bLastBall = false;
   var nPegHited = 0;
   function Ball()
   {
      super();
      this._cDM = game.DataManager.getInstance();
      this._aHitedPegs = new Array();
   }
   function setParams()
   {
      this.nTempX = this._x;
      this.nTempY = this._y;
      this.nXVel = 0;
      this.nYVel = 0;
      this.nRadius = this._cDM.nBallRadius;
      this.nDiametr = this._cDM.nBallDiametr;
      this._width = this.nDiametr;
      this._height = this.nDiametr;
      this._arrPegs = this._cDM._aPegs;
      this.nBreakSpeed = this._cDM.nBreakSpeed;
      this.nGravity = this._cDM.nGravity;
      this.nBounciness = this._cDM.nBounciness;
      this.nDamageRadius = this._cDM.nDamageRadius;
      this._parent._shooter.setCurBall(this);
   }
   function thisOnEnterFrame()
   {
      if(this._parent.bInPause)
      {
         return;
      }
      this.moveMe();
      this.checkDead();
      this.checkWalls();
      this.checkPegs();
      this.checkExtras();
      this.renderMe();
   }
   function looseSpeed()
   {
      this.nXVel *= this.nBounciness;
      this.nYVel *= this.nBounciness;
   }
   function moveMe()
   {
      this.nYVel += this.nGravity;
      this.nTempX += this.nXVel;
      this.nTempY += this.nYVel;
   }
   function renderMe()
   {
      this.nXPos = this.nTempX;
      this.nYPos = this.nTempY;
      this._x = this.nTempX;
      this._y = this.nTempY;
   }
   function checkWalls()
   {
      if(this.nTempX > 782 - this.nRadius)
      {
         this.nXVel *= -1;
         this.looseSpeed();
         this.nTempX = 782 - this.nRadius;
      }
      else if(this.nTempX < 18 + this.nRadius)
      {
         this.nTempX = 18 + this.nRadius;
         this.nXVel *= -1;
         this.looseSpeed();
      }
      else if(this.nTempY < 68 + this.nRadius)
      {
         this.nYVel *= -1;
         this.nTempY = 68 + this.nRadius;
         this.looseSpeed();
      }
   }
   function addScores(hitedObject)
   {
      var _loc2_ = 0;
      if(hitedObject.sType == "greenPeg" || hitedObject.sType == "bluePeg")
      {
         _loc2_ = (hitedObject.nPoints + this.nPegHited * this._cDM.nHitBonus) * this.nMultiplier * this._cDM.nPMMultiplier;
         _loc2_ = Math.ceil(_loc2_);
      }
      this._parent.scorePoints(_loc2_);
   }
   function checkPegs()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this._arrPegs.length; _loc2_++)
      {
         _loc3_ = this.getDistance(this._arrPegs[_loc2_]);
         if(_loc3_ < 35)
         {
            this.collisionDetection(this._arrPegs[_loc2_]);
         }
      }
   }
   function shoot()
   {
      var _loc5_ = this._cDM.nBallSpeed;
      this._x = this._cDM.nBallXPos;
      this._y = this._cDM.nBallYPos;
      this.nTempX = this._cDM.nBallXPos;
      this.nTempY = this._cDM.nBallYPos;
      var _loc4_ = _root._xmouse - this._cDM.nBallXPos;
      var _loc3_ = _root._ymouse - this._cDM.nBallYPos;
      var _loc6_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      var _loc8_ = _loc4_ / _loc6_;
      var _loc7_ = _loc3_ / _loc6_;
      this.nXVel += _loc8_ * _loc5_;
      this.nYVel += _loc7_ * _loc5_;
      this._cDM.nBallsInGame++;
      this.onEnterFrame = mx.utils.Delegate.create(this, this.thisOnEnterFrame);
   }
   function checkDead()
   {
      var _loc2_ = 600;
      if(this.nTempY > _loc2_)
      {
         this.imDead();
      }
   }
   function imDead()
   {
      delete this.onEnterFrame;
      this.nIntervalID = _global.setInterval(this, "removeHitedPegs", 200);
      this._cDM.nBallsInGame--;
   }
   function getDistance(peg)
   {
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      var _loc4_ = undefined;
      _loc3_ = this.nTempX - peg.nX;
      _loc2_ = this.nTempY - peg.nY;
      _loc4_ = _loc3_ * _loc3_ + _loc2_ * _loc2_;
      return Math.sqrt(_loc4_);
   }
   function collisionDetection(peg)
   {
      var _loc9_ = undefined;
      var _loc8_ = undefined;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      var _loc2_ = undefined;
      var _loc14_ = undefined;
      var _loc21_ = undefined;
      var _loc20_ = undefined;
      var _loc19_ = undefined;
      var _loc18_ = undefined;
      var _loc17_ = undefined;
      var _loc23_ = undefined;
      var _loc13_ = undefined;
      var _loc10_ = undefined;
      var _loc22_ = undefined;
      var _loc16_ = undefined;
      var _loc12_ = undefined;
      var _loc11_ = undefined;
      var _loc6_ = undefined;
      var _loc15_ = undefined;
      _loc9_ = 0;
      _loc8_ = 0;
      _loc5_ = this.nXPos;
      _loc3_ = this.nYPos;
      _loc4_ = peg.nX;
      _loc2_ = peg.nY;
      _loc14_ = this.nRadius + peg.nRadius;
      _loc21_ = -2 * this.nXVel * _loc9_ + this.nXVel * this.nXVel + _loc9_ * _loc9_;
      _loc20_ = -2 * _loc5_ * _loc9_ - 2 * _loc4_ * this.nXVel + 2 * _loc5_ * this.nXVel + 2 * _loc4_ * _loc9_;
      _loc19_ = -2 * _loc5_ * _loc4_ + _loc5_ * _loc5_ + _loc4_ * _loc4_;
      _loc18_ = -2 * this.nYVel * _loc8_ + this.nYVel * this.nYVel + _loc8_ * _loc8_;
      _loc17_ = -2 * _loc3_ * _loc8_ - 2 * _loc2_ * this.nYVel + 2 * _loc3_ * this.nYVel + 2 * _loc2_ * _loc8_;
      _loc23_ = -2 * _loc3_ * _loc2_ + _loc3_ * _loc3_ + _loc2_ * _loc2_;
      _loc13_ = _loc21_ + _loc18_;
      _loc10_ = _loc20_ + _loc17_;
      _loc22_ = _loc19_ + _loc23_ - _loc14_ * _loc14_;
      _loc16_ = Math.sqrt(_loc10_ * _loc10_ - 4 * _loc13_ * _loc22_);
      _loc12_ = (-_loc10_ + _loc16_) / (2 * _loc13_);
      _loc11_ = (-_loc10_ - _loc16_) / (2 * _loc13_);
      if(_loc12_ > 0 && _loc12_ <= 1)
      {
         _loc6_ = _loc12_;
         _loc15_ = true;
      }
      if(_loc11_ > 0 && _loc11_ <= 1)
      {
         if(_loc6_ == null || _loc11_ < _loc12_)
         {
            _loc6_ = _loc11_;
            _loc15_ = true;
         }
      }
      if(_loc15_)
      {
         if(this.sType == "red")
         {
            this.nTempX = this.nXPos + this.nXVel * _loc6_;
            this.nTempY = this.nYPos + this.nYVel * _loc6_;
            this.damageInRadius();
            this.nTempX = this.nXPos + this.nXVel;
            this.nTempY = this.nYPos + this.nYVel;
            peg.playHitSound();
         }
         else if(this.speed() < this.nBreakSpeed)
         {
            this.looseSpeed();
            this.reaction(peg, _loc5_, _loc4_, _loc3_, _loc2_, _loc6_);
         }
         else
         {
            this.looseSpeed();
            if(!peg.bHited)
            {
               this.pegHited(peg);
            }
         }
      }
   }
   function reaction(peg, xl1, xl2, yl1, yl2, nTime) /*: 32 5 31 29 30 28 4 */
   {
      var _loc11_ = undefined;
      var _loc15_ = undefined;
      var _loc8_ = undefined;
      var _loc9_ = undefined;
      var _loc21_ = undefined;
      var _loc22_ = undefined;
      var _loc24_ = undefined;
      var _loc26_ = undefined;
      var _loc18_ = undefined;
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      var _loc7_ = undefined;
      var _loc6_ = undefined;
      var _loc17_ = undefined;
      var _loc16_ = undefined;
      var _loc23_ = undefined;
      var _loc25_ = undefined;
      var _loc27_ = undefined;
      var _loc20_ = undefined;
      var _loc10_ = undefined;
      var _loc19_ = this.nRadius + peg.nRadius;
      _loc10_ = this.getDistance(peg);
      _loc11_ = 0.001;
      _loc15_ = 99999;
      _loc8_ = this.nXVel;
      _loc9_ = this.nYVel;
      _loc21_ = 0;
      _loc22_ = 0;
      _loc24_ = xl1 - xl2;
      _loc26_ = yl1 - yl2;
      _loc18_ = Math.atan2(_loc26_, _loc24_);
      _loc3_ = Math.cos(_loc18_);
      _loc2_ = Math.sin(_loc18_);
      _loc7_ = _loc8_ * _loc3_ + _loc9_ * _loc2_;
      _loc6_ = 0;
      _loc17_ = _loc9_ * _loc3_ - _loc8_ * _loc2_;
      _loc16_ = 0;
      _loc23_ = _loc11_ * _loc7_ + _loc15_ * _loc6_;
      _loc25_ = _loc7_ - _loc6_;
      _loc27_ = (_loc23_ + _loc11_ * _loc25_) / (_loc11_ + _loc15_);
      _loc20_ = _loc27_ - _loc7_ + _loc6_;
      _loc7_ = _loc20_;
      _loc6_ = 0;
      _loc8_ = _loc7_ * _loc3_ - _loc17_ * _loc2_;
      _loc9_ = _loc17_ * _loc3_ + _loc7_ * _loc2_;
      _loc21_ = _loc6_ * _loc3_ - _loc16_ * _loc2_;
      _loc22_ = _loc16_ * _loc3_ + _loc6_ * _loc2_;
      this.nTempX = this.nXPos + this.nXVel * nTime;
      this.nTempY = this.nYPos + this.nYVel * nTime;
      _loc10_ = this.getDistance(peg);
      if(_loc10_ < _loc19_)
      {
         if(this.nTempY < peg.nY)
         {
            _loc14_ = _loc19_ - _loc10_;
            _loc13_ = _loc14_ * _loc3_;
            _loc12_ = _loc14_ * _loc2_;
            _loc13_ *= 1.5;
            _loc12_ *= 1.5;
            if(this.nBounciness < 51)
            {
               this.nTempX = this.nXPos + _loc13_ + this.nXVel * nTime * 2;
               this.nTempY = this.nYPos + _loc12_ + this.nYVel * nTime * 2;
            }
            else
            {
               this.nTempX = this.nXPos + _loc13_ + this.nXVel * nTime;
               this.nTempY = this.nYPos + _loc12_ + this.nYVel * nTime;
            }
         }
         else
         {
            this.nTempX = this.nXPos + this.nXVel * nTime;
            this.nTempY = this.nYPos + this.nYVel * nTime;
         }
      }
      if(this.nTempX > peg.nX)
      {
         this.nTempX += 2;
      }
      else
      {
         this.nTempX -= 2;
      }
      if(!peg.bHited)
      {
         this.pegHited(peg);
      }
      peg.playHitSound();
      this.nXVel = _loc8_;
      this.nYVel = _loc9_;
      if(this.sType == "steel")
      {
         this.damageInRadius();
      }
   }
   function damageInRadius()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this._arrPegs.length; _loc2_++)
      {
         _loc3_ = this.getDistance(this._arrPegs[_loc2_]);
         if(_loc3_ < this.nDamageRadius && !this._arrPegs[_loc2_].bHited)
         {
            this.pegHited(this._arrPegs[_loc2_]);
         }
      }
   }
   function speed()
   {
      var _loc2_ = undefined;
      _loc2_ = this.nXVel * this.nXVel + this.nYVel * this.nYVel;
      return Math.sqrt(_loc2_);
   }
   function checkExtras()
   {
      for(var _loc2_ = 0; _loc2_ < this._cDM._aExtraOjcts.length; _loc2_++)
      {
         if(!this._cDM._aExtraOjcts[_loc2_]._bRest && this._cDM._aExtraOjcts[_loc2_].hitTest(this._x, this._y, true))
         {
            this._cDM._aExtraOjcts[_loc2_].hited();
            if(this._cDM._aExtraOjcts[_loc2_].bBingo)
            {
               this._parent.addToTube(this.sType);
               this.bLastBall = false;
               this.imDead();
               this._visible = false;
            }
         }
      }
   }
   function pegHited(peg)
   {
      peg.hited();
      this.nPegHited++;
      this._aHitedPegs.push(peg);
      this.addScores(peg);
   }
   function removeHitedPegs()
   {
      if(this._aHitedPegs.length < 1)
      {
         _global.clearInterval(this.nIntervalID);
         this._parent.imDead(this);
      }
      this._aHitedPegs[0].gotoAndPlay("end");
      this._aHitedPegs[0].playExplodeSound();
      for(var _loc3_ = 0; _loc3_ < this._cDM._aPegs.length; _loc3_++)
      {
         if(this._aHitedPegs[0] == this._cDM._aPegs[_loc3_])
         {
            this._cDM._aPegs.splice(_loc3_, 1);
         }
      }
      var _loc4_ = this._aHitedPegs[0].sType;
      this._cDM._oPegTypes[_loc4_]--;
      this._aHitedPegs.splice(0, 1);
   }
}
