function gameInit()
{
   mainCalls = 0;
   score = 0;
   this.onEnterFrame = function()
   {
      if(!this.blnPause)
      {
         this.main();
         this.main();
      }
   };
}
function moveBall(obj)
{
   if(!obj.blnLockGravity)
   {
      obj.vY += gravity;
   }
   if(!obj.blnLockMovement)
   {
      obj.oldX = obj.x;
      obj.oldY = obj.y;
      obj.x += obj.vX;
      obj.y += obj.vY;
      _loc2_ = Math.sqrt(sqr(obj.vX) + sqr(obj.vY));
      if(blnSpeedBonus == true)
      {
         if(_loc2_ < bonusSpeed)
         {
            _loc3_ = bonusSpeed / _loc2_;
            obj.vX *= _loc3_;
            obj.vY *= _loc3_;
         }
      }
      else if(_loc2_ > absMaxSpeed)
      {
         _loc3_ = absMaxSpeed / _loc2_;
         obj.vX *= _loc3_;
         obj.vY *= _loc3_;
      }
      else if(_loc2_ > startSlowingAt)
      {
         _loc4_ = slowingAccel * (_loc2_ - startSlowingAt) / slowHalfInt;
         _loc3_ = (_loc2_ - _loc4_) / _loc2_;
         obj.vX *= _loc3_;
         obj.vY *= _loc3_;
      }
   }
}
function startNudging()
{
   trace("START NUDGE");
   nudgeTurnsA = 1;
   if(blnNudgeStart)
   {
      _root._y -= YNudgeAmp;
      if(blnLeftNudge)
      {
         _root._x -= XNudgeAmp;
      }
      else
      {
         _root._x += XNudgeAmp;
      }
   }
   else
   {
      _root._y += YNudgeAmp;
      if(blnLeftNudge)
      {
         _root._x += XNudgeAmp;
      }
      else
      {
         _root._x -= XNudgeAmp;
      }
   }
   for(var _loc2_ = 0; _loc2_ < arrBalls.length; _loc2_++)
   {
      if(blnNudgeStart)
      {
         if(blnLeftNudge)
         {
            arrBalls[_loc2_].vX += XNudgeAmp / nudgeTurns;
         }
         else
         {
            arrBalls[_loc2_].vX -= XNudgeAmp / nudgeTurns;
         }
         arrBalls[_loc2_].vY += YNudgeAmp / nudgeTurns;
      }
      else
      {
         if(blnLeftNudge)
         {
            arrBalls[_loc2_].vX -= XNudgeAmp / nudgeTurns;
         }
         else
         {
            arrBalls[_loc2_].vX += XNudgeAmp / nudgeTurns;
         }
         arrBalls[_loc2_].vY -= YNudgeAmp / nudgeTurns;
      }
   }
}
function stopNudging()
{
   trace("STOP NUDGE");
   if(nudgeTurnsA > 0)
   {
      for(_loc1_ = 0; _loc1_ < arrBalls.length; _loc1_++)
      {
         if(blnNudgeStart)
         {
            arrBalls[_loc1_].vY -= YNudgeAmp / nudgeTurns;
            if(blnLeftNudge)
            {
               arrBalls[_loc1_].vX -= XNudgeAmp / nudgeTurns;
            }
            else
            {
               arrBalls[_loc1_].vX += XNudgeAmp / nudgeTurns;
            }
         }
         else
         {
            arrBalls[_loc1_].vY += YNudgeAmp / nudgeTurns;
            if(blnLeftNudge)
            {
               arrBalls[_loc1_].vX += XNudgeAmp / nudgeTurns;
            }
            else
            {
               arrBalls[_loc1_].vX -= XNudgeAmp / nudgeTurns;
            }
         }
      }
   }
}
function trc(theString)
{
   trace(theString + ": " + eval(theString));
}
function main()
{
   var i;
   var j;
   for(i = 0; i < arrBalls.length; i++)
   {
      var thisBall = arrBalls[i];
      moveBall(thisBall);
      var comp;
      var k = arrComponents.length;
      var j;
      var obj = {x: thisBall.x, y: thisBall.y};
      this.localToGlobal(obj);
      for(j = 0; j < k; j++)
      {
         comp = arrComponents[j];
         if(comp.blnCheck && comp.blnEnabled)
         {
            if(thisBall.location == comp.location || comp.location == "everywhere")
            {
               if(comp.hitTest(obj.x, obj.y, false))
               {
                  if(comp.blnHitCheck)
                  {
                     if(comp.mcCheckArea.hitTest(obj.x, obj.y, true))
                     {
                        comp.activate(thisBall);
                     }
                  }
                  else if(comp.check(thisBall))
                  {
                     comp.activate(thisBall);
                  }
               }
               else
               {
                  comp.reset(thisBall);
               }
            }
         }
      }
      for(j = i + 1; j < arrBalls.length; j++)
      {
         var thatBall = arrBalls[j];
         if(thatBall.location == thisBall.location && Math.abs(thisBall.x - thatBall.x) < 2 * ballR && Math.abs(thisBall.y - thatBall.y) < 2 * ballR)
         {
            var r = Math.sqrt(Math.abs(thisBall.x - thatBall.x) + Math.abs(thisBall.y - thatBall.y));
            if(r < 2 * ballR)
            {
               var thisVel = Math.sqrt(sqr(thisBall.vX) + sqr(thisBall.vY));
               var thatVel = Math.sqrt(sqr(thatBall.vX) + sqr(thatBall.vY));
               var blnSwap = false;
               if(thatVel > thisVel)
               {
                  var tmpObj = thatBall;
                  thatBall = thisBall;
                  thisBall = tmpObj;
                  blnSwap = true;
               }
               thisBall.vX -= thatBall.vX;
               thisBall.vY -= thatBall.vY;
               var vX = thatBall.vX;
               var vY = thatBall.vY;
               extCollision(thisBall, thatBall);
               thisBall.vX += vX;
               thisBall.vY += vY;
               if(blnSwap)
               {
                  var tmpObj = thatBall;
                  thatBall = thisBall;
                  thisBall = tmpObj;
                  blnSwap = false;
               }
               if(thisBall.blnAllowCollis)
               {
                  thisBall.blnLockMovement = false;
                  thisBall.blnLockGravity = false;
               }
               if(thatBall.blnAllowCollis)
               {
                  thatBall.blnLockMovement = false;
                  thatBall.blnLockGravity = false;
               }
            }
         }
      }
   }
   if(nudgeTurnsA > 0)
   {
      nudgeTurnsA++;
      if(nudgeTurnsA > nudgeTurns + 1)
      {
         stopNudging();
         nudgeTurnsA = 0;
      }
   }
   if(mainCalls % updateTurns == 0)
   {
      for(var h = 0; h < arrBalls.length; h++)
      {
         arrBalls[h]._x = arrBalls[h].x;
         arrBalls[h]._y = arrBalls[h].y;
      }
      var minDep;
      var maxDep;
      var b;
      var k;
      var x1;
      var y1;
      for(i = 0; i < arrBalls.length; i++)
      {
         var thisBall = arrBalls[i];
         if(thisBall.location == "table")
         {
            minDep = yObjDepth - 10 + i + 1;
            maxDep = frontObjDepth - 10 + i + 1;
            for(j = 0; j < arrYDepObjs.length; j++)
            {
               if(thisBall.hitTest(arrYDepObjs[j]))
               {
                  if(arrYDepObjs[j].blnDS)
                  {
                     y1 = arrYDepObjs[j].DSK * (thisBall.x - arrYDepObjs[j].DSX);
                     if(y1 < 0 - (thisBall.y - arrYDepObjs[j].DSY))
                     {
                        maxDep = 10 * (j - 1) + (i + 1) + yObjDepth;
                     }
                     else
                     {
                        minDep = 10 * j + (i + 1) + yObjDepth;
                     }
                  }
                  else if(thisBall.y < arrYDepObjs[j]._y)
                  {
                     maxDep = 10 * (j - 1) + (i + 1) + yObjDepth;
                  }
                  else
                  {
                     minDep = 10 * j + (i + 1) + yObjDepth;
                  }
               }
            }
            thisBall.swapDepths(minDep);
         }
         else
         {
            for(j = 0; j < arrRamps.length; j++)
            {
               if(thisBall.location == arrRamps[j])
               {
                  thisBall.swapDepths(eval(arrRamps[j] + "BallDepth") + i);
               }
            }
         }
      }
   }
   mainCalls++;
}
function extCollision(obj1, obj2)
{
   var _loc4_ = undefined;
   var _loc7_ = undefined;
   var _loc3_ = undefined;
   var _loc8_ = Math.sqrt(sqr(obj1.x - obj2.x) + sqr(obj1.y - obj2.y));
   var _loc6_ = Math.sqrt(sqr(obj1.vX) + sqr(obj1.vY));
   _loc4_ = horAzim(obj1.x, obj1.y, obj2.x, obj2.y);
   _loc3_ = horAzim(obj1.vX, obj1.vY, 0, 0);
   if(Math.abs(_loc4_ - _loc3_) > 1.5707963267948966 && Math.abs(_loc4_ - _loc3_) < 4.71238898038469)
   {
      _loc5_ = 0.5 * _loc6_ * Math.abs(Math.cos(_loc4_ - _loc3_));
      if(_loc5_ < gameInterval / 10)
      {
         _loc5_ = 0;
      }
      if(obj2.blnAllowCollis)
      {
         obj2.vX -= _loc5_ * Math.cos(_loc4_);
         obj2.vY += _loc5_ * Math.sin(_loc4_);
      }
      if(Math.abs(obj1.x - obj2.x) > 0.1)
      {
         if(_loc8_ > Math.abs(obj2.x - obj1.x))
         {
            if(obj1.y > obj2.y)
            {
               obj1.y = obj2.y + Math.sqrt(sqr(2 * ballR) - sqr(obj2.x - obj1.x));
            }
            else
            {
               obj1.y = obj2.y - Math.sqrt(sqr(2 * ballR) - sqr(obj2.x - obj1.x));
            }
         }
      }
      if(obj1.blnAllowCollis)
      {
         _loc3_ -= 3.141592653589793;
         if(_loc3_ < 0)
         {
            _loc3_ = 6.283185307179586 + _loc3_;
         }
         _loc7_ = 2 * _loc4_ - _loc3_;
         obj1.vX = 0.5 * Math.cos(_loc7_) * _loc6_;
         obj1.vY = -0.5 * Math.sin(_loc7_) * _loc6_;
      }
   }
}
function horAzim(destX, destY, sourceX, sourceY)
{
   var _loc1_ = Math.atan((0 - (destY - sourceY)) / (destX - sourceX));
   if(destX < sourceX)
   {
      _loc1_ += 3.141592653589793;
   }
   if(_loc1_ < 0)
   {
      _loc1_ += 6.283185307179586;
   }
   return _loc1_;
}
function sqr(x)
{
   return x * x;
}
function destributeComponentDepths()
{
   var comp;
   var k = arrComponents.length;
   for(var j = 0; j < k; j++)
   {
      comp = arrComponents[j];
      var depth = comp.getDepth();
      var y = comp._y;
      if(comp.yDepthMode)
      {
         var g = -1;
         do
         {
            g++;
         }
         while(g < arrYDepObjs.length && y >= arrYDepObjs[g]._y);
         arrYDepObjs.splice(g, 0, comp);
      }
      else if(comp.alwaysInFront)
      {
         var f = -1;
         do
         {
            f++;
         }
         while(f < arrFrontDepObjs.length && depth >= arrFrontDepObjs[f].getDepth());
         arrFrontDepObjs.splice(f, 0, comp);
      }
      else
      {
         var f = -1;
         do
         {
            f++;
         }
         while(f < arrBackDepObjs.length && depth >= arrBackDepObjs[f].getDepth());
         arrBackDepObjs.splice(f, 0, comp);
      }
   }
   for(var j = 0; j < arrFrontDepObjs.length; j++)
   {
      arrFrontDepObjs[j].swapDepths(frontObjDepth + j * 10);
   }
   for(var j = 0; j < arrYDepObjs.length; j++)
   {
      arrYDepObjs[j].swapDepths(yObjDepth + j * 10);
      if(arrYDepObjs[j].DS._alpha > 0)
      {
         arrYDepObjs[j].blnDS = true;
         arrYDepObjs[j].blnDS._rotation %= 180;
         arrYDepObjs[j].DSK = Math.tan((0 - (arrYDepObjs[j].DS._rotation + arrYDepObjs[j]._rotation)) / 180 * 3.141592653589793);
         arrYDepObjs[j].DSX = arrYDepObjs[j].DS._x + arrYDepObjs[j]._x;
         arrYDepObjs[j].DSY = arrYDepObjs[j].DS._y + arrYDepObjs[j]._y;
         arrYDepObjs[j].DS.swapDepths(arrYDepObjs[j].getNextHighestDepth());
         arrYDepObjs[j].DS.removeMovieClip();
      }
   }
   for(var j = 0; j < arrBackDepObjs.length; j++)
   {
      arrBackDepObjs[j].swapDepths(backObjDepth + j * 10);
   }
   mcHighest.swapDepths(mcHighestDepth);
   mcInfoDisplayer.swapDepths(mcHighestDepth + 1);
   for(var j = 0; j < arrRamps.length; j++)
   {
      var f = 0;
      for(var h = 0; h < eval(arrRamps[j] + "Bottom").length; h++)
      {
         this[eval(arrRamps[j] + "Bottom")[h]].swapDepths(eval(arrRamps[j] + "Depths")[f]);
         f++;
      }
      for(var h = 0; h < eval(arrRamps[j] + "Top").length; h++)
      {
         this[eval(arrRamps[j] + "Top")[h]].swapDepths(eval(arrRamps[j] + "Depths")[f]);
         var dd = this[eval(arrRamps[j] + "Top")[h]].getDepth();
         f++;
      }
   }
}
function componentsInit()
{
   var i;
   var j;
   if(XMLexists)
   {
      var arrCompNodes = paramXML.childNodes[0].childNodes;
      for(i = 0; i < arrCompNodes.length; i++)
      {
         var arrParamNodes = arrCompNodes[i].childNodes;
         for(j = 0; j < arrParamNodes.length; j++)
         {
            switch(arrTypes[arrCompNodes[i].attributes.type][j])
            {
               case "Number":
                  set(arrCompNodes[i].nodeName + "." + arrParamNodes[j].nodeName, Number(arrParamNodes[j].firstChild.nodeValue));
                  break;
               case "String":
                  set(arrCompNodes[i].nodeName + "." + arrParamNodes[j].nodeName, arrParamNodes[j].firstChild.nodeValue);
                  break;
               case "Boolean":
                  if(arrParamNodes[j].firstChild.nodeValue == "true")
                  {
                     set(arrCompNodes[i].nodeName + "." + arrParamNodes[j].nodeName, true);
                  }
                  else
                  {
                     set(arrCompNodes[i].nodeName + "." + arrParamNodes[j].nodeName, false);
                  }
                  break;
               default:
                  switch(arrParamNodes[j].nodeName)
                  {
                     case "activateScore":
                        set(arrCompNodes[i].nodeName + "." + arrParamNodes[j].nodeName, Number(arrParamNodes[j].firstChild.nodeValue));
                        break;
                     case "yDepthMode":
                     case "alwaysInFront":
                        if(arrParamNodes[j].firstChild.nodeValue == "true")
                        {
                           set(arrCompNodes[i].nodeName + "." + arrParamNodes[j].nodeName, true);
                        }
                        else
                        {
                           set(arrCompNodes[i].nodeName + "." + arrParamNodes[j].nodeName, false);
                        }
                        break;
                  }
                  break;
            }
         }
      }
   }
   else
   {
      for(i = 0; i < arrComponents.length - 1; i++)
      {
         var s = arrComponents[i]._name;
         var f = i;
         var cmp;
         for(j = i + 1; j < arrComponents.length; j++)
         {
            cmp = arrComponents[j]._name;
            if(s > cmp)
            {
               s = cmp;
               f = j;
            }
         }
         var o;
         o = arrComponents[i];
         arrComponents[i] = arrComponents[f];
         arrComponents[f] = o;
         s = arrComponentTypes[f];
         arrComponentTypes[f] = arrComponentTypes[i];
         arrComponentTypes[i] = s;
      }
      for(i = 0; i < arrComponents.length - 1; i++)
      {
      }
      var rootNode = paramXML.createElement("components");
      paramXML.appendChild(rootNode);
      rootNode.attributes.proper = "true";
      var compNode;
      var paramNode;
      var tValue;
      for(i = 0; i < arrComponents.length; i++)
      {
         compNode = paramXML.createElement(arrComponents[i]._name);
         rootNode.appendChild(compNode);
         compNode.attributes.type = arrComponentTypes[i];
         var d = arrProperties[arrComponentTypes[i]].length;
         for(j = 0; j < d; j++)
         {
            paramNode = paramXML.createElement(arrProperties[arrComponentTypes[i]][j]);
            tValue = paramXML.createTextNode(String(eval(arrComponents[i]._name + "." + arrProperties[arrComponentTypes[i]][j])));
            paramNode.appendChild(tValue);
            compNode.appendChild(paramNode);
         }
         paramNode = paramXML.createElement("activateScore");
         tValue = paramXML.createTextNode(arrComponents[i].activateScore);
         paramNode.appendChild(tValue);
         compNode.appendChild(paramNode);
         paramNode = paramXML.createElement("yDepthMode");
         tValue = paramXML.createTextNode(arrComponents[i].yDepthMode);
         paramNode.appendChild(tValue);
         compNode.appendChild(paramNode);
         paramNode = paramXML.createElement("alwaysInFront");
         tValue = paramXML.createTextNode(arrComponents[i].alwaysInFront);
         paramNode.appendChild(tValue);
         compNode.appendChild(paramNode);
      }
      mcHighest.mcXMLReport._y += 550;
      mcHighest.textArea1._y += 550;
      mcHighest.textArea1.text = paramXML.toString();
   }
}
function addScore(obj, numScore)
{
   var _loc2_ = numScore * scoreMultiplier;
   if(blnBumperBonus)
   {
      if(obj == leftBumper || obj == centerBumper || obj == rightBumper)
      {
         _loc2_ *= 5;
      }
   }
   this.score += _loc2_;
   if(!blnTilt)
   {
      txtScore.text = this.score;
   }
}
function gamePause(flag)
{
   blnPause = flag;
   if(blnFranticLights)
   {
      if(!flag)
      {
         setTimeout(stopFranticLights, 1000);
      }
   }
   if(flag)
   {
      Key.removeListener(keyUpListener);
      Key.removeListener(keyDownListener);
   }
   else
   {
      Key.addListener(keyUpListener);
      Key.addListener(keyDownListener);
   }
}
keyDownListener.onKeyDown = function() /*: 7 */
{
   var _loc4_ = Key.getCode();
   for(i = 0; i < arrKeyPlunger.length; i++)
   {
      if(_loc4_ == arrKeyPlunger[i])
      {
         if(!arrPlungers[0].blnCharging && gameStarted)
         {
            sndSpring.start();
         }
         arrPlungers[0].charge();
         break;
      }
   }
   for(i = 0; i < arrKeyLFlipper.length; i++)
   {
      if(_loc4_ == arrKeyLFlipper[i] && !blnTilt)
      {
         for(_loc2_ = 0; _loc2_ < arrFlippers.length; _loc2_++)
         {
            if(arrFlippers[_loc2_].blnLeft == true && arrFlippers[_loc2_].blnFlipped == false)
            {
               arrFlippers[_loc2_].flip();
               shiftSwitchLeft();
               sndFlipper1.start(0, 1);
            }
         }
         break;
      }
   }
   for(i = 0; i < arrKeyRFlipper.length; i++)
   {
      if(_loc4_ == arrKeyRFlipper[i] && !blnTilt)
      {
         for(_loc2_ = 0; _loc2_ < arrFlippers.length; _loc2_++)
         {
            if(arrFlippers[_loc2_].blnLeft == false && arrFlippers[_loc2_].blnFlipped == false)
            {
               arrFlippers[_loc2_].flip();
               if(_loc2_ == 1)
               {
                  shiftSwitchRight();
               }
               sndFlipper2.start(0, 1);
            }
         }
         break;
      }
   }
   for(i = 0; i < arrKeyNudge.length; i++)
   {
      if(_loc4_ == arrKeyNudge[i] && !blnTilt)
      {
         for(_loc2_ = 0; _loc2_ < arrBalls.length; _loc2_++)
         {
            _loc3_ = {x: arrBalls[_loc2_].x, y: arrBalls[_loc2_].y};
            this.localToGlobal(_loc3_);
            if(plunger1.mcLaunchArea.hitTest(_loc3_.x, _loc3_.y, true))
            {
               break;
            }
         }
         if(_loc2_ >= arrBalls.length && arrBalls.length > 0)
         {
            nudge();
         }
      }
   }
};
keyUpListener.onKeyUp = function()
{
   var _loc2_ = Key.getCode();
   for(i = 0; i < arrKeyPlunger.length; i++)
   {
      if(_loc2_ == arrKeyPlunger[i] && !lockPlunger)
      {
         arrPlungers[0].launch();
         sndSpring.stop();
         break;
      }
   }
   for(i = 0; i < arrKeyLFlipper.length; i++)
   {
      if(_loc2_ == arrKeyLFlipper[i] && !blnTilt)
      {
         for(_loc1_ = 0; _loc1_ < arrFlippers.length; _loc1_++)
         {
            if(arrFlippers[_loc1_].blnLeft == true && arrFlippers[_loc1_].blnFlipped == true)
            {
               arrFlippers[_loc1_].release();
            }
         }
         break;
      }
   }
   for(i = 0; i < arrKeyRFlipper.length; i++)
   {
      if(_loc2_ == arrKeyRFlipper[i] && !blnTilt)
      {
         for(_loc1_ = 0; _loc1_ < arrFlippers.length; _loc1_++)
         {
            if(arrFlippers[_loc1_].blnLeft == false && arrFlippers[_loc1_].blnFlipped == true)
            {
               arrFlippers[_loc1_].release();
            }
         }
         break;
      }
   }
};
this.onMouseMove = function()
{
   plunger1.mcLaunchVector._rotation = 0 - (horAzim(this._xmouse, this._ymouse, plunger1._x, plunger1._y) * 180 / 3.141592653589793 - 90);
};
this.onMouseDown = function()
{
};
