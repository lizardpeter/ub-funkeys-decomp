function sqr(qq)
{
   return qq * qq;
}
function ballPos()
{
   var _loc3_ = 6;
   var _loc4_ = Math.round((this._xmouse - mcBall._x) / _loc3_);
   var _loc2_ = mcBall._x + _loc4_;
   if(!(_loc2_ < leftBorder + 30 || _loc2_ > rightBorder - 30))
   {
      mcBall._x = _loc2_;
   }
   else if(_loc2_ < leftBorder + 30)
   {
      mcBall._x = leftBorder + 30;
   }
   else
   {
      mcBall._x = rightBorder - 30;
   }
}
function throwB()
{
   arrXCoords.unshift(this._xmouse);
   arrYCoords.unshift(this._ymouse);
   if(arrXCoords.length >= 6)
   {
      arrXCoords.pop();
   }
   if(arrYCoords.length >= 6)
   {
      arrYCoords.pop();
   }
}
function roll()
{
   if(blnAllowThr)
   {
      if(!blnRoll)
      {
         blnRoll = true;
         mcBall.gotoAndStop(1);
         mcBall._xscale = 30;
         mcBall._yscale = mcBall._xscale;
         mcBall._y = gameHeight;
         if(dY < 0)
         {
            mcBall.mcBallAnim.gotoAndPlay(2);
         }
         else
         {
            mcBall.mcBallAnim.gotoAndPlay(8);
         }
         snd1.attachSound("roll");
         snd1.setVolume(70);
         snd1.start(0, 100);
         snd2.attachSound("rollStart");
         snd2.setVolume(60);
         snd2.start(0, 1);
      }
      switch(numCalc)
      {
         case 0:
            numCalc++;
            distRatio = viewDistStart / Math.sqrt(viewHeightDist * viewHeightDist + viewHeight * viewHeight);
            if(distRatio < minDistRatio)
            {
               distRatio = minDistRatio;
            }
            viewCos = Math.sqrt(Math.cos(Math.atan(viewHeightDist / viewHeight))) - 0.14;
            dX1 = dX * distRatio;
            dY1 = dY * distRatio * viewCos;
            snd1.setVolume(100 * distRatio * Math.abs(dY) / maxVel);
            mcBall._yscale = distRatio * 100;
            mcBall._xscale = mcBall._yscale;
            moveAngle = Math.atan(-dY * distRatio * viewCos / dX1);
            if(moveAngle < 0)
            {
               moveAngle = PI + moveAngle;
            }
            if(dY < 0)
            {
               if(moveAngle < PI / 2 - maxAngle)
               {
                  moveAngle = PI / 2 - maxAngle;
                  syncAngle();
               }
               else if(moveAngle > PI / 2 + maxAngle)
               {
                  moveAngle = PI / 2 + maxAngle;
                  syncAngle();
               }
            }
            break;
         case 1:
            numCalc++;
            distRatio = viewDistStart / Math.sqrt(sqr(viewHeightDist) + sqr(viewHeight));
            if(distRatio < minDistRatio)
            {
               distRatio = minDistRatio;
               viewHeightDist = Math.sqrt(sqr(viewDistStart / distRatio) - sqr(viewHeight));
            }
            dX1 = dX * distRatio;
            snd1.setVolume(100 * distRatio * Math.abs(dY) / maxVel);
            mcBall._yscale = distRatio * 100;
            mcBall._xscale = mcBall._yscale;
         case 2:
            numCalc = 1;
            viewCos = Math.sqrt(Math.cos(Math.atan(viewHeightDist / viewHeight))) - 0.14;
            break;
         default:
            numCalc++;
      }
      if((gameHeight - mcBall._y) / (mcBall._x - leftBorder) > bATang && borderCollision >= 0 && mcBall._y > trampY + 5)
      {
         borderCollision = -1;
         if(dY < 0)
         {
            moveAngle = borderAngle - reflectRatio * (moveAngle - borderAngle) * borderProect;
         }
         else
         {
            moveAngle = (borderAngle - moveAngle) / borderProect + borderAngle;
         }
         snd2.attachSound("border");
         snd2.setVolume(150 * distRatio);
         snd2.start(0, 1);
         syncAngle();
      }
      else if((gameHeight - mcBall._y) / (rightBorder - mcBall._x) > bATang && borderCollision <= 0 && mcBall._y > trampY + 5)
      {
         borderCollision = 1;
         if(dY < 0)
         {
            moveAngle = (PI - borderAngle - moveAngle) * reflectRatio * borderProect + (PI - borderAngle);
         }
         else
         {
            moveAngle = (0 - (moveAngle - PI + borderAngle)) / borderProect + PI - borderAngle;
         }
         snd2.attachSound("border");
         snd2.setVolume(150 * distRatio);
         snd2.start(0, 1);
         syncAngle();
      }
      dY1 = dY * distRatio * viewCos;
      mcBall._y += dY1;
      mcBall._x += dX1;
      viewHeightDist -= dY;
      dY *= 0.997;
      if(mcBall._y <= trampY - dRend)
      {
         snd1.stop();
         snd2.stop();
         strState = "air";
         borderCollision = 0;
         vX = dX1 * 0.7;
         vY = -0.25 * dY;
         vZ = vY * Math.tan(beta - 0.38);
         z1 = ballR;
         x1 = mcBall._x;
         y1 = 0;
         mcBall.mcBikeShadow._visible = false;
      }
      if(mcBall._y > gameHeight && dY > 0)
      {
         snd1.stop();
         snd2.stop();
         snd1.attachSound("boardFall");
         snd1.setVolume(10);
         snd1.start(0, 1);
         txtTop.text = "0";
         txtTop.setTextFormat(textF);
         ballCnt -= 1;
         roundInit();
      }
   }
}
function syncAngle()
{
   if(moveAngle == PI / 2 - maxAngle)
   {
      dX1 = Math.abs(dY1) / Math.tan(PI / 2 - maxAngle);
      vel = Math.sqrt(dY1 * dY1 + dX1 * dX1);
   }
   else if(moveAngle == PI / 2 + maxAngle)
   {
      dX1 = Math.abs(dY1) / Math.tan(PI / 2 + maxAngle);
      vel = Math.sqrt(dY1 * dY1 + dX1 * dX1);
   }
   else
   {
      vel = Math.sqrt(dY1 * dY1 + dX1 * dX1);
      dX1 = vel * Math.cos(moveAngle) * reflectRatio * 0.9;
      if(dY > 0 && !(moveAngle < PI / 2 && moveAngle > borderAngle && mcBAll._x < center) && !(moveAngle > PI / 2 && moveAngle < PI - borderAngle && mcBAll._x > center))
      {
         dX1 *= -0.5;
         vel *= 0.7;
      }
   }
   dX = dX1 / distRatio;
   if(dY < 0)
   {
      dY1 = -vel * Math.sin(moveAngle);
   }
   else
   {
      dY1 = vel * Math.sin(moveAngle);
   }
   dY = dY1 / distRatio / viewCos;
}
function air()
{
   var _loc2_ = undefined;
   var _loc3_ = undefined;
   var _loc4_ = undefined;
   if(Math.abs(x1 - center) < holeRadExt + 30 && Math.abs(y1 - midHoleY - 14) < 3 * holeRadExt && z1 < 60)
   {
      vY -= mg / Math.sin(alpha + PI / 16);
      vZ -= mg / Math.cos(alpha + PI / 16);
   }
   else
   {
      vY -= mg / Math.sin(alpha);
      vZ -= mg / Math.cos(alpha);
   }
   x1 += vX;
   y1 += vY;
   z1 += vZ;
   if(y1 < 0)
   {
      if(Math.atan(z1 / -y1) < alpha)
      {
         toRollState();
      }
   }
   if(!blnOut)
   {
      topBrdCollision();
   }
   if(z1 < ballR + 2 && !blnToHole)
   {
      tmp = checkBallToHole(holeRadExt - ballR + 5);
      if(tmp > -1)
      {
         hObj = arrNameHoles[tmp];
         blnToHole = true;
         hX = arrXHoles[tmp];
         hY = arrYHoles[tmp];
         mcBall.swapDepths(arrBackHoleDepths[tmp] + 50);
         this.attachMovie("mcHoleMask", "mcHoleMask", this.getNextHighestDepth());
         mcHoleMask._x = hX;
         mcHoleMask._y = hObj._y;
         mcBall.setMask(mcHoleMask);
      }
      else
      {
         strState = "board";
         mcBall.mcBallAnim.gotoAndPlay(8);
         snd1.attachSound("boardFall");
         snd1.setVolume(40);
         snd1.start(0, 1);
         boardCollision = 0;
         _loc2_ = Math.sqrt((y1 - circleY) * (y1 - circleY) + (x1 - center) * (x1 - center));
         borderCollision = 0;
         vY *= 0.3;
         vX *= 0.8;
         vZ = 0;
      }
   }
   if(z1 < holeHeight + ballR)
   {
      if(!blnToHole)
      {
         tmp = checkBallToHole(holeRadExt + dPreDepth);
         mcBall.swapDepths(2000);
         if(tmp > -1)
         {
            if(tmp < 5)
            {
               gy = checkDepth(arrXHoles[tmp], arrYHoles[tmp], holeRadExt);
               if(gy)
               {
                  if(y1 > arrHolesY[tmp] + 7)
                  {
                     mcBall.swapDepths(arrBackHoleDepths[tmp] - 50);
                  }
                  else
                  {
                     mcBall.swapDepths(arrFrontHoleDepths[tmp] - 50);
                  }
               }
               else
               {
               }
            }
            else
            {
               if(tmp == 13)
               {
                  if(checkDepth(arrXHoles[3], arrYHoles[3], holeRadExt))
                  {
                     mcBall.swapDepths(arrBackHoleDepths[3] - 50);
                  }
                  if(checkDepth(arrXHoles[1], arrYHoles[1], holeRadExt))
                  {
                     mcBall.swapDepths(arrFrontHoleDepths[1] - 50);
                  }
               }
               if(tmp == 34)
               {
                  if(checkDepth(arrXHoles[4], arrYHoles[4], holeRadExt))
                  {
                     mcBall.swapDepths(arrBackHoleDepths[4] - 50);
                  }
                  if(checkDepth(arrXHoles[3], arrYHoles[3], holeRadExt))
                  {
                     mcBall.swapDepths(arrFrontHoleDepths[3] - 50);
                  }
               }
            }
         }
         _loc2_ = Math.sqrt(sqr(x1 - center) + sqr(y1 - circleY - dPreDepth / 2));
         if(_loc2_ < circleRad + ballR && _loc2_ > circleRad - ballR)
         {
            if(checkDepth(center, circleY, circleRad))
            {
               if(y1 < circleY)
               {
                  mcBall.swapDepths(1150);
               }
               else
               {
                  mcBall.swapDepths(650);
               }
            }
         }
         else if(_loc2_ > arcRad - ballR && _loc2_ < arcRad + ballR && y1 < circleY)
         {
            if(checkDepth(center, circleY, arcRad))
            {
               mcBall.swapDepths(1250);
            }
         }
         tmp = checkBallToHole(holeRadExt + ballR + 3);
         if(tmp > -1)
         {
            if(tmp < 5)
            {
               circleBorder3D(arrXHoles[tmp], arrYHoles[tmp], holeRadExt);
            }
            else if(tmp == 13)
            {
               circleBorder3D(arrXHoles[1], arrYHoles[1], holeRadExt);
               circleBorder3D(arrXHoles[3], arrYHoles[3], holeRadExt);
            }
            else if(tmp == 34)
            {
               circleBorder3D(arrXHoles[3], arrYHoles[3], holeRadExt);
               circleBorder3D(arrXHoles[4], arrYHoles[4], holeRadExt);
            }
         }
         _loc2_ = Math.sqrt(sqr(x1 - center) + sqr(y1 - circleY));
         if(_loc2_ < circleRad + ballR && _loc2_ > circleRad - ballR)
         {
            circleBorder3D(center, circleY, circleRad);
         }
         else if(y1 < circleY - 4 && _loc2_ < arcRad + ballR && _loc2_ > arcRad - ballR)
         {
            circleBorder3D(center, circleY, arcRad);
         }
      }
      else
      {
         if(z1 < -70)
         {
            hit(hObj);
            return;
         }
         _loc2_ = sqr(x1 - hX) + sqr(y1 - hY);
         if(_loc2_ > sqr(holeRadExt - ballR - 1))
         {
            internalCollision(hX, hY);
         }
      }
      if(y1 > circleY - 9 && y1 <= topHoleY - 3)
      {
         if(x1 <= leftGutter + ballR && x1 >= leftGutter - ballR)
         {
            circleBorder3D(-200, circleY + 30, leftGutter + 200);
         }
         else if(x1 >= rightGutter - ballR && x1 <= rightGutter + ballR)
         {
            circleBorder3D(-200, circleY + 30, rightGutter + 200);
         }
      }
   }
   render();
}
function board()
{
   var _loc4_ = undefined;
   var _loc1_ = undefined;
   var _loc2_ = undefined;
   var _loc3_ = undefined;
   vY -= mg * sinAlpha;
   x1 += vX;
   y1 += vY;
   _loc3_ = Math.sqrt(vX * vX + vY * vY);
   _loc4_ = Math.sqrt(sqr(y1 - circleY) + sqr(x1 - center));
   if(_loc4_ > circleRad + ballR - 10 && _loc4_ < circleRad + ballR + 1)
   {
      _loc1_ = Math.atan((y1 - circleY) / (x1 - center));
      if(x1 < center)
      {
         _loc1_ += PI;
      }
      if(_loc1_ < 0)
      {
         _loc1_ = 2 * PI + _loc1_;
      }
      _loc2_ = Math.atan(vY / vX);
      if(vX < 0)
      {
         _loc2_ += PI;
      }
      if(_loc2_ < 0)
      {
         _loc2_ = 2 * PI + _loc2_;
      }
      if(Math.abs(_loc1_ - _loc2_) > PI / 2 && Math.abs(_loc1_ - _loc2_) < 3 * PI / 2)
      {
         snd2.attachSound("airBorder");
         snd2.setVolume(_loc3_ * 6);
         snd2.start(0, 1);
         if(borderCollision == 0 || y1 <= circleY + 14)
         {
            if(Math.abs(vX) > 0.3 || y1 > circleY + 9)
            {
               if(mcBall.getDepth() != 650)
               {
                  mcBall.swapDepths(650);
               }
               borderCollision++;
               _loc1_ = 2 * _loc1_ - PI - _loc2_;
               vX = 0.5 * Math.cos(_loc1_) * _loc3_;
               vY = 0.5 * Math.sin(_loc1_) * _loc3_;
            }
         }
         else if(!blnRolled)
         {
            strState = "topCircle";
            tmpVel = -vY * Math.cos(_loc1_) + vX * Math.sin(_loc1_);
            circleH = (tmpVel * tmpVel * 3 + y1 - (circleY - circleRad) - 6) * Math.sin(alpha);
            vX = tmpVel;
         }
      }
   }
   if(_loc4_ <= circleRad - ballR + 8 && _loc4_ > circleRad - ballR - 2)
   {
      _loc1_ = Math.atan((y1 - circleY) / (x1 - center));
      if(x1 < center)
      {
         _loc1_ += PI;
      }
      if(_loc1_ < 0)
      {
         _loc1_ = 2 * PI + _loc1_;
      }
      _loc2_ = Math.atan(vY / vX);
      if(vX < 0)
      {
         _loc2_ += PI;
      }
      if(_loc2_ < 0)
      {
         _loc2_ = 2 * PI + _loc2_;
      }
      if(Math.abs(_loc1_ - _loc2_) < PI / 2 || Math.abs(_loc1_ - _loc2_) > 3 * PI / 2 && (_loc1_ > 3 * PI / 2 || _loc2_ > 3 * PI / 2))
      {
         snd2.attachSound("airBorder");
         snd2.setVolume(_loc3_ * 6);
         snd2.start(0, 1);
         if(borderCollision == 0)
         {
            if(mcBall.getDepth() != 1150)
            {
               mcBall.swapDepths(1150);
            }
            borderCollision++;
            _loc1_ = 2 * _loc1_ - PI - _loc2_;
            vX = 0.5 * Math.cos(_loc1_) * _loc3_;
            vY = 0.5 * Math.sin(_loc1_) * _loc3_;
         }
         else if(y1 < circleY - 2 && !blnRolled)
         {
            strState = "bottomCircle";
            tmpVel = vY * Math.cos(_loc1_) - vX * Math.sin(_loc1_);
            dd = 100 / (y1 - circleY + circleRad + 1);
            circleH = (tmpVel * tmpVel * 3 + y1 - (circleY - circleRad) - 100 / (y1 - circleY + circleRad + 1)) * Math.sin(alpha);
            vX = tmpVel;
         }
      }
   }
   if(_loc4_ >= arcRad - ballR && _loc4_ <= arcRad - ballR + 9 && y1 <= circleY - 20)
   {
      if(_loc3_ > 2)
      {
         snd2.attachSound("border");
         snd2.setVolume(_loc3_ * 4);
         snd2.start(0, 1);
      }
      strState = "bottomCircle";
      blnRolled = true;
      circleRad = arcRad;
      _loc3_ = Math.sqrt(vX * vX + vY * vY);
      circleH = (_loc3_ * _loc3_ * 3 + y1 - (circleY - circleRad) - 100 / (y1 - circleY + circleRad + 1) - 1) * Math.sin(alpha);
      if(x1 >= center)
      {
         if(vX > 0)
         {
            vX *= -1;
         }
         else
         {
         }
      }
      else if(vX < 0)
      {
         vX *= -1;
      }
   }
   holesExtCollision();
   if(!blnOut)
   {
      topBrdCollision();
   }
   if(y1 < 0 && !blnOut)
   {
      toRollState();
   }
   if(blnOut && y1 < -320)
   {
      roundInit();
   }
   checkHoles();
   if(blnOut)
   {
      mcBall.swapDepths(30);
   }
   if(y1 > circleY - 20 && y1 <= topHoleY - 3)
   {
      if(x1 < leftGutter + ballR && x1 > leftGutter && vX < 0)
      {
         x1 = leftGutter + ballR;
         vX *= -0.6;
         if(y1 < circleY - 7)
         {
            vX = 0;
         }
         if(Math.abs(vX) > 0.5)
         {
            snd1.attachSound("gutBorder");
            snd1.setVolume(vX * 12);
            snd1.start(0, 1);
         }
      }
      else if(x1 > rightGutter - ballR && x1 < rightGutter && vX > 0)
      {
         vX *= -0.6;
         x1 = rightGutter - ballR;
         if(y1 < circleY - 7)
         {
            vX = 0;
         }
         if(Math.abs(vX) > 0.5)
         {
            snd1.attachSound("gutBorder");
            snd1.setVolume(vX * 12);
            snd1.start(0, 1);
         }
      }
   }
   ballDepth = 1350;
   if(y1 > circleY)
   {
      if(_loc4_ > circleRad)
      {
         ballDepth = 650;
      }
      else if(y1 > midHoleY)
      {
         balLDepth = 750;
      }
      else if(y1 > bottomHoleY)
      {
         ballDepth = 950;
      }
      else
      {
         ballDepth = 1150;
      }
      if(y1 > topHoleY)
      {
         ballDepth = 50;
      }
   }
   else if(_loc4_ < circleRad)
   {
      ballDepth = 1150;
   }
   else if(_loc4_ < arcRad)
   {
      ballDepth = 1250;
   }
   else
   {
      ballDepth = 1350;
   }
   if(blnOut)
   {
      ballDepth = 30;
   }
   mcBall.swapDepths(ballDepth);
   render();
}
function topCircle()
{
   var _loc1_ = undefined;
   var _loc2_ = undefined;
   blnRolled = true;
   if(mcBall.getDepth() != 650)
   {
      mcBall.swapDepths(650);
   }
   _loc1_ = Math.atan((y1 - circleY) / (x1 - center));
   if(x1 < center)
   {
      _loc1_ += PI;
   }
   if(_loc1_ < 0)
   {
      _loc1_ = 2 * PI + _loc1_;
   }
   h = (circleRad + circleRad * Math.sin(_loc1_)) * Math.sin(alpha);
   if(h > circleH)
   {
      circleH = h;
   }
   _loc2_ = Math.sqrt((circleH - h) / 3);
   vX = vX / Math.abs(vX) * Math.sin(_loc1_) * _loc2_;
   if(Math.abs(vX) < 0.001)
   {
      if(vX == 0)
      {
         if(x1 <= center)
         {
            vX = -0.003;
         }
         else
         {
            vX = 0.003;
         }
      }
      else
      {
         vX *= -6;
      }
   }
   x1 += vX;
   if(isNaN(y1))
   {
      y1 -= 0.93 * _loc2_;
   }
   else
   {
      y1 = circleY + Math.sqrt((circleRad + ballR) * (circleRad + ballR) - (center - x1) * (center - x1));
      if(isNaN(y1))
      {
         y1 = (trampY - mcBall._y - dRend) / Math.cos(beta) - 2;
      }
   }
   checkHoles();
   render();
   if(y1 < circleY + 6)
   {
      vY = -_loc2_;
      strState = "board";
   }
   holesExtCollision();
}
function bottomCircle()
{
   var _loc1_ = undefined;
   var _loc2_ = undefined;
   blnRolled = true;
   if(circleRad == arcRad)
   {
      mcBall.swapDepths(1250);
   }
   else
   {
      mcBall.swapDepths(1150);
   }
   _loc1_ = Math.atan((y1 - circleY) / (x1 - center));
   if(x1 < center)
   {
      _loc1_ += PI;
   }
   if(_loc1_ < 0)
   {
      _loc1_ = 2 * PI + _loc1_;
   }
   h = (circleRad + circleRad * Math.sin(_loc1_)) * Math.sin(alpha);
   if(h > circleH)
   {
      circleH = h + 0.1;
      if(h < circleRad * Math.sin(alpha) - 3 && circleRad != arcRad)
      {
         x1 > center ? (vX = -0.1) : (vX = 0.1);
      }
      if(circleRad == arcRad)
      {
         x1 > center ? (vX = -0.1) : (vX = 0.1);
      }
   }
   else if(circleH - h > 10)
   {
      circleH *= 0.998;
   }
   _loc2_ = Math.sqrt((circleH - h) / 3);
   vX = -vX / Math.abs(vX) * Math.sin(_loc1_) * _loc2_;
   if(isNaN(vX))
   {
      vX = 0;
   }
   if(Math.abs(vX) < 1e-08)
   {
      if(vX == 0)
      {
         if(x1 >= center)
         {
            vX = -4e-08;
         }
         else
         {
            vX = 4e-08;
         }
      }
      else
      {
         vX *= -4;
      }
   }
   if(_loc1_ < 7 * PI / 4 && _loc1_ > 5 * PI / 4)
   {
      x1 += vX;
      y1 = circleY - Math.sqrt((circleRad - ballR) * (circleRad - ballR) - (center - x1) * (center - x1));
      if(isNaN(y1))
      {
         y1 = circleY - 3;
      }
   }
   else if(x1 > center)
   {
      vY = vX / Math.abs(vX) * Math.cos(_loc1_) * _loc2_;
      y1 += vY;
      x1 = center + Math.sqrt((circleRad - ballR) * (circleRad - ballR) - (circleY - y1) * (circleY - y1));
   }
   else
   {
      vY = vX / Math.abs(vX) * Math.cos(_loc1_) * _loc2_;
      y1 += vY;
      x1 = center - Math.sqrt((circleRad - ballR) * (circleRad - ballR) - (circleY - y1) * (circleY - y1));
   }
   render();
   checkHoles();
   if(circleRad == arcRad)
   {
      if(y1 > circleY - 20)
      {
         vY = _loc2_;
         strState = "board";
         circleRad = 66;
      }
      else if(y1 > circleY - 1)
      {
         vY *= -1;
      }
   }
}
function checkHoles()
{
   var _loc3_ = undefined;
   var _loc1_ = undefined;
   var _loc2_ = 1.4;
   _loc1_ = vX * vX + vY * vY;
   if(Math.abs(x1 - center) < ballR + 3 && Math.abs(y1 - circleGapY) < ballR + 2)
   {
      if(_loc1_ < 130)
      {
         strState = "toHole";
         hX = center;
         hY = circleGapY - 3;
         hObj = mcCircleGap;
         holeVel = Math.sqrt(_loc1_) / 2;
      }
   }
   if(Math.abs(x1 - center) < ballR + 2 && Math.abs(y1 - borderGapY) < ballR + 2)
   {
      if(_loc1_ < 130)
      {
         strState = "toHole";
         hX = center;
         hY = borderGapY - 3;
         hObj = mcBorderGap;
         holeVel = Math.sqrt(_loc1_) / 2;
      }
   }
}
function toHole()
{
   var _loc2_ = undefined;
   if(toHoleState == 0)
   {
      this.attachMovie("mcHoleMask", "mcHoleMask", this.getNextHighestDepth());
      mcHoleMask._x = center;
      mcHoleMask._y = hObj._y - 10;
      mcHoleMask._xscale = 150;
      mcBall.setMask(mcHoleMask);
      mcBall.swapDepths(hObj.getDepth() + 49);
      toHoleState = 1;
      _loc2_ = Math.atan((y1 - (hY + 1)) / (x1 - hX));
      if(x1 < hX)
      {
         _loc2_ += PI;
      }
      if(_loc2_ < 0)
      {
         _loc2_ = 2 * PI + _loc2_;
      }
      if(holeVel < 0.7)
      {
         holeVel = 0.7;
      }
      vX = -Math.cos(_loc2_) * holeVel;
      vY = -Math.sin(_loc2_) * holeVel;
   }
   if(toHoleState == 1)
   {
      vX *= holeAccel;
      vY *= holeAccel;
      x1 += vX;
      y1 += vY;
      render();
      if(Math.abs(y1 - (hY + 1)) < 4 && Math.abs(x1 - hX) < 4)
      {
         toHoleState = 2;
         vX /= 5;
         vY = -1;
      }
   }
   if(toHoleState == 2)
   {
      vY -= mg / 3 * holeVel;
      y1 += vY;
      x1 += vX;
      if(Math.abs(y1 - hY) < 2 || y1 < 0)
      {
      }
      if(mcBall.getDepth() == 700)
      {
         mcBall._yscale *= 0.9;
         mcBall._alpha -= 4 * holeVel;
      }
      render();
      if(hY - y1 > ballR + 20 || y1 < 0)
      {
         hit(hObj);
      }
   }
}
function hit(mc)
{
   var _loc2_ = 0;
   switch(mc._name)
   {
      case "mcBorderGap":
         _loc2_ += 10;
         snd2.attachSound("10_points");
         snd2.setVolume(100);
         snd2.start(0, 1);
         break;
      case "mcCircleGap":
         _loc2_ += 20;
         snd2.attachSound("20_points");
         snd2.setVolume(100);
         snd2.start(0, 1);
         break;
      case "mcBHoleBack":
         _loc2_ += 30;
         snd2.attachSound("30_points");
         snd2.setVolume(100);
         snd2.start(0, 1);
         break;
      case "mcMHoleBack":
         _loc2_ += 40;
         snd2.attachSound("40_points");
         snd2.setVolume(90);
         snd2.start(0, 1);
         break;
      case "mcLTHoleBack":
         _loc2_ += 100;
         snd2.attachSound("100_points");
         snd2.setVolume(80);
         snd2.start(0, 1);
         break;
      case "mcMTHoleBack":
         _loc2_ += 50;
         snd2.attachSound("50_points");
         snd2.setVolume(100);
         snd2.start(0, 1);
         break;
      case "mcRTHoleBack":
         _loc2_ += 100;
         snd2.attachSound("100_points");
         snd2.setVolume(100);
         snd2.start(0, 1);
         break;
   }
   this.scores += _loc2_;
   roundInit();
}
function render()
{
   var _loc1_ = undefined;
   var _loc2_ = undefined;
   if(strState == "air")
   {
      mcBall._x = x1;
      r = Math.sqrt(y1 * y1 + z1 * z1);
      arctan = Math.atan(z1 / y1);
      if(arctan < 0 && z1 > 0)
      {
         arctan = PI + arctan;
      }
      mcBall._y = trampY - r * Math.cos(arctan - beta);
      _loc2_ = z1 / tanBeta;
      _loc1_ = (y1 - _loc2_) / _loc2_ * z1;
   }
   else if(strState == "roll")
   {
      return;
   }
   else
   {
      mcBall._x = x1;
      mcBall._y = trampY - y1 * Math.cos(beta) - dRend;
      _loc1_ = sinBeta * y1;
   }
   if(_loc1_ < 0)
   {
      _loc1_ = 0;
   }
   if(y1 < 0)
   {
      _loc1_ = 0;
   }
   _loc1_ = _loc1_ / 2 + viewHeightDist;
   distRatio = viewDistStart / Math.sqrt(sqr(_loc1_) + viewHeight_2);
   mcBall._yscale = 100 * distRatio;
   mcBall._xscale = mcBall._yscale;
}
function extCollision(x, y, r)
{
   var _loc2_ = undefined;
   var _loc1_ = undefined;
   if(sqr(x - x1) + sqr(y - y1) < sqr(r + ballR + 1))
   {
      vel = 0.8 * Math.sqrt(vX * vX + vY * vY);
      if(vel < 1.3)
      {
         vel = 1.3;
      }
      _loc2_ = Math.atan((y1 - y) / (x1 - x));
      if(x1 < x)
      {
         _loc2_ += PI;
      }
      if(_loc2_ < 0)
      {
         _loc2_ = 2 * PI + _loc2_;
      }
      _loc1_ = Math.atan(vY / vX);
      if(vX < 0)
      {
         _loc1_ += PI;
      }
      if(_loc1_ < 0)
      {
         _loc1_ = 2 * PI + _loc1_;
      }
      if(Math.abs(_loc2_ - _loc1_) > PI / 2 && Math.abs(_loc2_ - _loc1_) < 3 * PI / 2)
      {
         if(vel > 1.4)
         {
            snd2.attachSound("border");
            snd2.setVolume(vel * 8);
            snd2.start(0, 1);
         }
         _loc1_ -= PI;
         if(_loc1_ < 0)
         {
            _loc1_ = 2 * PI + _loc1_;
         }
         _loc2_ = 2 * _loc2_ - _loc1_;
         vX = 0.6 * Math.cos(_loc2_) * vel;
         if(vX < 0.8)
         {
            vX = vX / Math.abs(vX) * 0.8;
         }
         vY = 0.6 * Math.sin(_loc2_) * vel;
      }
   }
}
function topBrdCollision()
{
   if(x1 < 213 || x1 > 577)
   {
      blnOut = true;
      mcBall.swapDepths(30);
   }
   if(x1 < leftBoard + 20 && y1 > 0 && vY < 0)
   {
      extCollision(borderTopLeft, 0, 19);
   }
   else if(x1 > rightBoard - 20 && y1 > 0 && vY < 0)
   {
      extCollision(borderTopRight, 0, 19);
   }
}
function circleBorder3D(x5, y5, r)
{
   var f;
   var f2;
   var b;
   var c;
   var cosGama;
   var L;
   var B;
   var z5;
   var volK;
   var r2;
   var x0 = x1;
   var y0 = y1;
   var z0 = z1;
   var x2;
   var y2;
   var z2;
   var x3;
   var y3;
   var z3;
   var x4;
   var y4;
   var z4;
   z5 = holeHeight;
   var xf = x0 - x5;
   var yf = y0 - y5;
   var zf = z0 - z5;
   L = Math.sqrt(sqr(xf) + sqr(yf)) / r;
   x2 = x5 - (x5 - x0) / L;
   y2 = y5 - (y5 - y0) / L;
   z2 = holeHeight;
   var xa = x2 - x5;
   var ya = y2 - y5;
   var za = z2 - z5;
   var xc = x0 - x2;
   var yc = y0 - y2;
   var zc = z0 - z2;
   var xd;
   var yd;
   var zd;
   f2 = sqr(xf) + sqr(yf) + sqr(zf);
   f = Math.sqrt(f2);
   cosGama = (xa * xf + ya * yf + za * zf) / f / r;
   b = f2 + sqr(r) - 2 * f * r * cosGama;
   if(b < ballR_2)
   {
      a = Math.sqrt(sqr(vX) + sqr(vY) + sqr(vZ));
      c = Math.sqrt(sqr(xc) + sqr(yc) + sqr(zc));
      cosGama = (xc * vX + yc * vY + zc * vZ) / a / c;
      if(cosGama < 0)
      {
         a = 2 * (sqr(xc) + sqr(yc) + sqr(zc));
         b = 2 * (xc * vX + yc * vY + zc * vZ);
         B = -b / a;
         xd = xc * B;
         yd = yc * B;
         zd = zc * B;
         vX = 0.6 * (2 * xd + vX);
         vY = 0.6 * (2 * yd + vY);
         vZ = 0.6 * (2 * zd + vZ);
         if(Math.abs(x1 - center) < holeRadExt - 1 && y1 > circleY - 23)
         {
            r2 = Math.sqrt(sqr(xf) + sqr(yf));
            if(r2 < r - 1)
            {
               var dty = Math.atan(xf / yf);
               if(yf < 0)
               {
                  vY += 0.5 * Math.cos(dty);
                  vX += 0.6 * Math.sin(dty);
               }
               else
               {
                  vZ -= 0.6 * Math.cos(dty);
                  vX -= 0.6 * Math.sin(dty);
               }
            }
         }
         removeMovieClip(eval("mcSpark" + round(y1)));
         this.attachMovie("mcSpark", "mcSpark" + round(y1), mcBall.getDepth() - 2, {_x: x2});
         sd = Math.sqrt(y2 * y2 + z2 * z2);
         arctan = Math.atan(z2 / y2);
         eval("mcSpark" + round(y1))._y = trampY - sd * Math.cos(arctan - beta);
         eval("mcSpark" + round(y1)).gotoAndPlay(1);
         volK = Math.abs(vX) + Math.abs(vY) + Math.abs(vZ);
         if(volK > 17)
         {
            volK = 17;
         }
         if(volK > 0.4)
         {
            snd2.attachSound("3DBorder");
            snd2.setVolume(Math.sqrt(Math.abs(cosGama)) * volK * 25);
            snd2.start(0, 1);
         }
      }
   }
}
function checkBallToHole(hb)
{
   var _loc2_ = undefined;
   if(hb > holeRadExt + ballR + 3)
   {
      _loc2_ = holeRadExt + ballR + 3;
   }
   else
   {
      _loc2_ = hb;
   }
   if(y1 < topHoleY + hb && y1 > topHoleY - hb)
   {
      if(x1 < rightHoleX + _loc2_)
      {
         if(x1 > rightHoleX - _loc2_)
         {
            return 2;
         }
         else if(x1 > center - _loc2_ && x1 < center + _loc2_)
         {
            if(y1 > midHoleY + hb)
            {
               return 1;
            }
            else
            {
               return 13;
            }
         }
         else if(x1 > leftHoleX - _loc2_ && x1 < leftHoleX + _loc2_)
         {
            return 0;
         }
         else
         {
            return -1;
         }
      }
      else
      {
         return -1;
      }
   }
   else if(x1 < center + _loc2_ && x1 > center - _loc2_)
   {
      if(y1 < midHoleY + hb)
      {
         if(y1 > midHoleY - hb)
         {
            if(y1 < topHoleY - hb)
            {
               if(y1 > bottomHoleY + hb)
               {
                  return 3;
               }
               else
               {
                  return 34;
               }
            }
            else
            {
               return 13;
            }
         }
         else if(y1 > bottomHoleY - hb)
         {
            if(y1 < midHoleY - hb)
            {
               return 4;
            }
            else
            {
               return 34;
            }
         }
         else
         {
            return -1;
         }
      }
      else
      {
         return -1;
      }
   }
   else
   {
      return -1;
   }
}
function internalCollision(x, y)
{
   var _loc1_ = undefined;
   var _loc2_ = undefined;
   var _loc3_ = undefined;
   _loc3_ = Math.sqrt(sqr(vX) + sqr(vY));
   _loc1_ = Math.atan((y1 - y) / (x1 - x));
   if(x1 < x)
   {
      _loc1_ += PI;
   }
   if(_loc1_ < 0)
   {
      _loc1_ = 2 * PI + _loc1_;
   }
   _loc2_ = Math.atan(vY / vX);
   if(vX < 0)
   {
      _loc2_ += PI;
   }
   if(_loc2_ < 0)
   {
      _loc2_ = 2 * PI + _loc2_;
   }
   if(Math.abs(_loc1_ - _loc2_) < PI / 2 || Math.abs(_loc1_ - _loc2_) > 3 * PI / 2 && (_loc1_ > 3 * PI / 2 || _loc2_ > 3 * PI / 2))
   {
      if(_loc3_ > 2)
      {
         snd2.attachSound("airBorder");
         snd2.setVolume(5 * _loc3_);
         snd2.start(0, 1);
      }
      _loc1_ = 2 * _loc1_ - PI - _loc2_;
      vX = 0.8 * Math.cos(_loc1_) * _loc3_;
      vY = 0.8 * Math.sin(_loc1_) * _loc3_;
   }
}
function checkDepth(x5, y5, r) /*: 16 12 9 15 */
{
   var _loc7_ = undefined;
   var _loc3_ = undefined;
   var _loc13_ = undefined;
   var _loc4_ = undefined;
   var _loc10_ = undefined;
   var _loc2_ = Math.tan(beta);
   var _loc6_ = 1 / _loc2_;
   var _loc1_ = undefined;
   var _loc11_ = undefined;
   var _loc14_ = undefined;
   var _loc5_ = undefined;
   var _loc8_ = undefined;
   _loc4_ = Math.sqrt(sqr(x1 - x5) + sqr(y1 - y5)) / r;
   _loc7_ = x5 - (x5 - x1) / _loc4_;
   _loc3_ = y5 - (y5 - y1) / _loc4_;
   _loc13_ = holeHeight;
   _loc14_ = _loc7_;
   _loc5_ = z1 - y1 * _loc2_;
   _loc8_ = _loc13_ + _loc3_ * _loc6_;
   _loc1_ = (_loc8_ - _loc5_) / (_loc6_ + _loc2_);
   _loc11_ = _loc1_ * _loc2_ + _loc5_;
   _loc10_ = sqr(x1 - _loc14_) + sqr(y1 - _loc1_) + sqr(z1 - _loc11_);
   if(_loc1_ > _loc3_ && y1 > _loc1_)
   {
      if(_loc10_ < ballR_2)
      {
         return true;
      }
      else
      {
         return false;
      }
   }
   else
   {
      return false;
   }
}
function toRollState()
{
   snd2.attachSound("boardFall");
   fallVol = 8 * Math.abs(vY + vZ);
   if(fallVol > 100)
   {
      fallVol = 100;
   }
   snd2.setVolume(fallVol);
   snd2.start(0, 1);
   snd1.attachSound("roll");
   snd1.setVolume(10);
   snd1.start(0, 100);
   if(strState == "board")
   {
      dY *= -0.4;
   }
   if(strState == "air")
   {
      dY = Math.cos(beta) * vZ - Math.sin(beta) * vY;
   }
   dX = vX * 2;
   if(dY < 0)
   {
      dY *= -1;
   }
   if(dY < 12)
   {
      dY = 12;
   }
   numCalc = 0;
   blnAllowThr = true;
   blnRoll = true;
   mcBall.mcBikeShadow._visible = true;
   mcBall.mcBallAnim.gotoAndPlay(8);
   strState = "roll";
}
function holesExtCollision()
{
   tmp = checkBallToHole(holeRadExt + ballR + 2);
   if(tmp > -1)
   {
      if(tmp < 5)
      {
         extCollision(arrXHoles[tmp], arrYHoles[tmp], holeRadExt);
      }
      else if(tmp == 13)
      {
         extCollision(arrXHoles[1], arrYHoles[1], holeRadExt);
         extCollision(arrXHoles[3], arrYHoles[3], holeRadExt);
      }
      else if(tmp == 34)
      {
         extCollision(arrXHoles[3], arrYHoles[3], holeRadExt);
         extCollision(arrXHoles[4], arrYHoles[4], holeRadExt);
      }
   }
}
function gamePause(flag)
{
   blnPause = flag;
}
