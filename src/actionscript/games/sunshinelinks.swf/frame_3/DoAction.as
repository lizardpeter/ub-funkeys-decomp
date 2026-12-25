function createText(numK, numD)
{
   trace("create field");
   sndHappy.start(0);
   if(_root.numKick != 10 && _root.numKick != 1)
   {
      sndClapping.start();
   }
   cnt++;
   if(_root.numDone == 0 && _root.numKick == 0)
   {
      _root.mcPresent.Result.txtResult = "";
   }
   else if(_root.numKick == 1)
   {
      _root.mcPresent.Result.txtResult = _root.txtHole;
      holeInOne.start(0);
   }
   else if(_root.numKick == _root.numDone)
   {
      _root.mcPresent.Result.txtResult = _root.txtGotPar;
   }
   else if(_root.numKick < _root.numDone)
   {
      if(Math.abs(_root.numKick - _root.numDone) == 1)
      {
         _root.mcPresent.Result.txtResult = _root.txtWere + String(_root.numDone - _root.numKick) + _root.txtStroke + _root.txtUnder;
      }
      else
      {
         _root.mcPresent.Result.txtResult = _root.txtWere + String(_root.numDone - _root.numKick) + _root.txtStrokes + _root.txtUnder;
      }
   }
   else if(_root.numKick > _root.numDone)
   {
      if(Math.abs(_root.numKick - _root.numDone) == 1)
      {
         _root.mcPresent.Result.txtResult = _root.txtWere + String(_root.numKick - _root.numDone) + _root.txtStroke + _root.txtOver;
      }
      else
      {
         _root.mcPresent.Result.txtResult = _root.txtWere + String(_root.numKick - _root.numDone) + _root.txtStrokes + _root.txtOver;
      }
   }
   _root.arrPoint[_root.numSector - 1] = _root.numKick;
   var _loc3_ = 0;
   for(var _loc2_ = 0; _loc2_ < 18; _loc2_++)
   {
      _loc3_ += _root.arrPoint[_loc2_];
   }
   _root.mcPresent.txtTotal = String(_loc3_);
   _root.Total = 180 - String(_loc3_);
}
function setTable()
{
   if(_root.arrPoint[0] != 0)
   {
      _root.mcPresent.txt1 = String(_root.arrPoint[0]);
   }
   if(_root.arrPoint[1] != 0)
   {
      _root.mcPresent.txt2 = String(_root.arrPoint[1]);
   }
   if(_root.arrPoint[2] != 0)
   {
      _root.mcPresent.txt3 = String(_root.arrPoint[2]);
   }
   if(_root.arrPoint[3] != 0)
   {
      _root.mcPresent.txt4 = String(_root.arrPoint[3]);
   }
   if(_root.arrPoint[4] != 0)
   {
      _root.mcPresent.txt5 = String(_root.arrPoint[4]);
   }
   if(_root.arrPoint[5] != 0)
   {
      _root.mcPresent.txt6 = String(_root.arrPoint[5]);
   }
   if(_root.arrPoint[6] != 0)
   {
      _root.mcPresent.txt7 = String(_root.arrPoint[6]);
   }
   if(_root.arrPoint[7] != 0)
   {
      _root.mcPresent.txt8 = String(_root.arrPoint[7]);
   }
   if(_root.arrPoint[8] != 0)
   {
      _root.mcPresent.txt9 = String(_root.arrPoint[8]);
   }
   if(_root.arrPoint[9] != 0)
   {
      _root.mcPresent.txt10 = String(_root.arrPoint[9]);
   }
   if(_root.arrPoint[10] != 0)
   {
      _root.mcPresent.txt11 = String(_root.arrPoint[10]);
   }
   if(_root.arrPoint[11] != 0)
   {
      _root.mcPresent.txt12 = String(_root.arrPoint[11]);
   }
   if(_root.arrPoint[12] != 0)
   {
      _root.mcPresent.txt13 = String(_root.arrPoint[12]);
   }
   if(_root.arrPoint[13] != 0)
   {
      _root.mcPresent.txt14 = String(_root.arrPoint[13]);
   }
   if(_root.arrPoint[14] != 0)
   {
      _root.mcPresent.txt15 = String(_root.arrPoint[14]);
   }
   if(_root.arrPoint[15] != 0)
   {
      _root.mcPresent.txt16 = String(_root.arrPoint[15]);
   }
   if(_root.arrPoint[16] != 0)
   {
      _root.mcPresent.txt17 = String(_root.arrPoint[16]);
   }
   if(_root.arrPoint[17] != 0)
   {
      _root.mcPresent.txt18 = String(_root.arrPoint[17]);
   }
}
function clipInit()
{
   _parent.gameStart();
   arrPole = new Array();
   _root.arrPole[0] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[1] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[2] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[3] = new Array(0, 0, 0, 0, 0, 2, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[4] = new Array(0, 0, 0, 0, 0, 3, 96, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[5] = new Array(0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[6] = new Array(0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[7] = new Array(0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[8] = new Array(0, 0, 0, 0, 0, 2, 95, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[9] = new Array(0, 0, 0, 0, 0, 3, 6, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[10] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[11] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[12] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[13] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.arrPole[14] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
   _root.mcBall._visible = false;
   _root.mcLuse._visible = false;
   _root.mcLuse2._x = -10;
   _root.mcLuse3._x = -10;
   _root.mcLuse4._x = -10;
   _root.mcBackGround._visible = false;
   _root.Home._visible = false;
}
function getPull()
{
   var _loc3_ = _root.mcBall._x;
   var _loc2_ = _root.mcBall._y;
   var _loc5_ = _root.mcLuse._x;
   var _loc4_ = _root.mcLuse._y;
   var _loc7_ = _root.vx;
   var _loc6_ = _root.vy;
   var _loc8_ = Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_);
   if((_loc3_ - _loc5_) * (_loc3_ - _loc5_) + (_loc2_ - _loc4_) * (_loc2_ - _loc4_) < 36 && _loc8_ < 4)
   {
      _root.numLose = 0;
      sndHole.start(0.3);
      _root.blnGame2 = false;
      return true;
   }
   _loc5_ = _root.mcLuse2._x;
   _loc4_ = _root.mcLuse2._y;
   if((_loc3_ - _loc5_) * (_loc3_ - _loc5_) + (_loc2_ - _loc4_) * (_loc2_ - _loc4_) < 36)
   {
      _root.numLose = 1;
      sndHole.start(0.3);
      return true;
   }
   _loc5_ = _root.mcLuse3._x;
   _loc4_ = _root.mcLuse3._y;
   if((_loc3_ - _loc5_) * (_loc3_ - _loc5_) + (_loc2_ - _loc4_) * (_loc2_ - _loc4_) < 36)
   {
      _root.numLose = 2;
      sndHole.start(0.3);
      return true;
   }
   _loc5_ = _root.mcLuse4._x;
   _loc4_ = _root.mcLuse4._y;
   if((_loc3_ - _loc5_) * (_loc3_ - _loc5_) + (_loc2_ - _loc4_) * (_loc2_ - _loc4_) < 36)
   {
      _root.numLose = 3;
      sndHole.start(0.3);
      return true;
   }
   else
   {
      return false;
   }
}
function stopBall(vX, vY) /*: 3 2 1 */
{
   if(Math.sqrt(vX * vX + vY * vY) < 0.3)
   {
      trace("stop ball");
      return true;
   }
   else
   {
      return false;
   }
}
function firstSpeed(ball_X, ball_Y, mouse_X, mouse_Y)
{
   _root.vx = (_root.mcBall._x - _root._xmouse) / 6;
   _root.vy = (_root.mcBall._y - _root._ymouse) / 6;
   trace("_root.mcBall._x " + _root.mcBall._x + " _root.mcPool._x " + _root.mcPool._x);
   trace("_root.mcBall._y " + _root.mcBall._y + " _root.mcPool._y " + _root.mcPool._y);
   _root.posBallX = _root.mcBall._x;
   _root.posBallY = _root.mcBall._y;
   _root.typeOfPole = poleType(_root.posBallX, _root.posBallY);
   Mouse.show();
   mcPool.gotoAndPlay(2);
   sndStroke.start();
}
function tD(td)
{
   return Math.floor(td / 40);
}
function poleType(x, y) /*: 6 5 4 */
{
   var _loc3_ = tD(x);
   var _loc2_ = tD(y);
   return _root.arrPole[_loc2_][_loc3_];
}
function boundsBall(type)
{
   var _loc3_ = tD(_root.posBallY) * 40 + 5;
   var _loc4_ = 40 + tD(_root.posBallY) * 40 - 5;
   var _loc2_ = tD(_root.posBallX) * 40 + 5;
   var _loc5_ = 40 + tD(_root.posBallX) * 40 - 5;
   switch(type)
   {
      case 0:
         break;
      case 1:
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 2:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 3:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 4:
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 5:
         if(_root.mcBall._y < _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(numSector == 17 && _root.mcBall._x <= _loc2_ && _root.mcBall._y >= _loc4_ && _root.vx < 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 6:
         if(_root.mcBall._y > _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(numSector == 17 && _root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 7:
         if(_root.mcBall._x < _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 8:
         if(_root.mcBall._x > _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 9:
         break;
      case 10:
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 11:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 12:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 13:
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 14:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 15:
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 16:
         if(_root.mcBall._y < _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx += 0.5;
         break;
      case 17:
         if(_root.mcBall._y < _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx -= 0.5;
         break;
      case 18:
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx += 0.5;
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx += 0.5;
         break;
      case 19:
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx -= 0.5;
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx -= 0.5;
         break;
      case 20:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         _root.vy += 0.5;
         break;
      case 21:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         _root.vy -= 0.5;
         break;
      case 22:
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         _root.vy += 0.5;
         break;
      case 23:
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         _root.vy -= 0.5;
         break;
      case 24:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         _root.vy += 0.5;
         break;
      case 25:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_ + 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_ - 1;
            _root.vx *= -1;
            sndWall.start(0);
         }
         _root.vy -= 0.5;
         break;
      case 26:
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx += 0.5;
         break;
      case 27:
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_ + 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx -= 0.5;
         break;
      case 28:
         if(_root.mcBall._x <= _loc2_ + 10)
         {
            _root.mcBall._x = _loc2_ + 11;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 29:
         if(_root.mcBall._y <= _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_ - 10;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 30:
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_ + 10;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 31:
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 32:
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ - 10)
         {
            _root.mcBall._y = _loc4_ - 11;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 33:
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ - 10)
         {
            _root.mcBall._y = _loc4_ - 11;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 34:
         if(_root.mcBall._y >= _loc4_ - 10)
         {
            _root.mcBall._y = _loc4_ - 11;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 35:
         _root.vx += 0.5;
         break;
      case 36:
         _root.vy += 0.5;
         break;
      case 37:
         if(_root.mcBall._y >= _loc4_ - 10)
         {
            _root.mcBall._y = _loc4_ - 10;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 38:
         if(_root.mcBall._y <= _loc3_ + 10)
         {
            _root.mcBall._y = _loc3_ - 1;
            _root.vy *= -1;
            sndWall.start(0);
         }
      case 40:
         _root.vx -= 0.5;
         break;
      case 41:
         _root.vy -= 0.5;
         break;
      case 42:
         _root.numSpiral = 1;
         _root.mcBall._visible = false;
         _root.mcBall._x = -10;
         _root.posBallX = -10;
         break;
      case 43:
         _root.numSpiral = 2;
         _root.mcBall._visible = false;
         _root.mcBall._x = -10;
         _root.posBallX = -10;
         break;
      case 44:
         if(_root.mcBall._y <= _loc3_ + 7)
         {
            _root.mcBall._y = _loc3_ + 7;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 45:
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_ + 7)
         {
            _root.mcBall._y = _loc3_ + 7;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 46:
         if(_root.mcBall._y <= _loc3_ + 7)
         {
            _root.mcBall._y = _loc3_ + 7;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 51:
         if(_root.mcBall._y < _loc3_ - 10)
         {
            _root.mcBall._y = _loc3_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ && _root.mcBall._x <= _loc2_ + 10)
         {
            _root.mcBall._y = _loc4_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 61:
         if(_root.mcBall._y > _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y <= _loc3_ && _root.mcBall._x <= _loc2_ + 10)
         {
            _root.mcBall._y = _loc3_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 71:
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x > _loc5_ && _root.mcBall._y > _loc4_ - 10)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 72:
         if(_root.mcBall._x <= _loc2_ + 10)
         {
            _root.mcBall._x = _loc2_ + 10;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 73:
         if(_root.mcBall._x < _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            _root.vy *= -1;
         }
         break;
      case 81:
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x < _loc2_ && _root.mcBall._y > _loc4_ - 10)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 83:
         if(_root.mcBall._x > _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(1);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(1);
         }
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.mcBall._x = _loc2_;
            _root.mcBall._y = _loc3_;
            _root.vx *= -1;
            sndWall.start(1);
            _root.vy *= -1;
         }
         break;
      case 91:
         if(_root.mcBall._x > _loc5_ && _root.mcBall._y > _loc4_ - 10)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(1);
         }
         if(_root.mcBall._x == _loc5_ && _root.mcBall._y == _loc4_ - 10 && _root.vx > 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            _root.vy *= -1;
            sndWall.start(1);
         }
         break;
      case 92:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y >= _loc4_ - 10)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(1);
         }
         break;
      case 93:
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ + 10)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(1);
         }
         break;
      case 94:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ + 10)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(1);
         }
         break;
      case 95:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(1);
            _root.vy *= -1;
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ && _root.vx > 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(1);
            _root.vy *= -1;
         }
         break;
      case 96:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y >= _loc4_ && _root.vx < 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(1);
            _root.vy *= -1;
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y >= _loc4_ && _root.vx > 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(1);
            _root.vy *= -1;
         }
         break;
      case 97:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y >= _loc4_ && _root.vx < 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(1);
            _root.vy *= -1;
         }
         break;
      case 98:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y >= _loc4_ - 10 && _root.vx > 0 && _root.vy > 0)
         {
            _root.mcBall._x = _loc2_;
            _root.vy *= -1;
            sndWall.start(1);
         }
         if(_root.mcBall._x <= _loc2_ - 1 && _root.mcBall._y >= _loc4_ - 9 && _root.vx < 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            _root.vy *= -1;
            sndWall.start(1);
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(1);
            _root.vy *= -1;
         }
         break;
      case 99:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(1);
            _root.vy *= -1;
         }
         break;
      case 100:
         if(_root.mcBall._x <= _loc2_ - 10)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(1);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_;
            _root.vy *= -1;
            sndWall.start(1);
         }
         if(_root.mcBall._x <= _loc2_)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ && _root.vx > 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 101:
         if(_root.mcBall._x >= _loc5_ + 10)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_ + 10)
         {
            _root.mcBall._y = _loc4_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._y >= _loc4_)
         {
            _root.mcBall._y = _loc4_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 102:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y >= _loc4_ - 10)
         {
            _root.mcBall._x = _loc2_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y >= _loc4_ && _root.vx > 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 103:
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ && _root.vx > 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 104:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         if(_root.mcBall._y >= _loc4_ && _root.mcBall._x <= _loc2_ && _root.vx < 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 105:
         if(_root.mcBall._y <= _loc3_ && _root.mcBall._x >= _loc5_ && _root.vx > 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y >= _loc4_ && _root.vx > 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 106:
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ && _root.vx > 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y >= _loc4_ && _root.vx > 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y >= _loc4_ && _root.vx < 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 107:
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ && _root.vx > 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y >= _loc4_ && _root.vx > 0 && _root.vy > 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 108:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y >= _loc4_ - 10)
         {
            _root.mcBall._x = _loc5_;
            _root.vx *= -1;
            sndWall.start(0);
         }
         break;
      case 108:
         if(_root.mcBall._x >= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
         break;
      case 181:
         if(_root.mcBall._y >= _loc4_ - 7)
         {
            _root.mcBall._y = _loc4_ - 7;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx += 0.5;
         break;
      case 191:
         if(_root.mcBall._y >= _loc4_ - 7)
         {
            _root.mcBall._y = _loc4_ - 7;
            _root.vy *= -1;
            sndWall.start(0);
         }
         _root.vx -= 0.5;
         break;
      case 201:
         if(_root.mcBall._y <= _loc3_ && _root.mcBall._x >= _loc2_ + 10 && _root.mcBall._x <= _loc5_ - 10)
         {
            _root.posBallX = 425;
            _root.posBallY = 230;
            _root.mcBall._x = 425;
            _root.mcBall._y = 230;
            _root.vy += 1.5;
            _root.vx = 0.01;
         }
         else
         {
            if(_root.mcBall._x >= _loc5_)
            {
               _root.mcBall._x = _loc5_;
               _root.vx *= -1;
               sndWall.start(0);
            }
            if(_root.mcBall._y <= _loc3_)
            {
               _root.mcBall._y = _loc3_;
               _root.vy *= -1;
               sndWall.start(0);
            }
         }
         break;
      case 202:
         if(_root.mcBall._y <= _loc3_ && _root.mcBall._x >= _loc2_ + 10 && _root.mcBall._x <= _loc5_ - 10)
         {
            _root.posBallX = 305;
            _root.posBallY = 230;
            _root.mcBall._x = 305;
            _root.mcBall._y = 230;
            _root.vy += 1.5;
            _root.vx = 0.01;
         }
         else
         {
            if(_root.mcBall._x <= _loc2_)
            {
               _root.mcBall._x = _loc2_;
               _root.vx *= -1;
               sndWall.start(0);
            }
            if(_root.mcBall._y <= _loc3_)
            {
               _root.mcBall._y = _loc3_;
               _root.vy *= -1;
               sndWall.start(0);
            }
         }
         break;
      case 203:
         if(_root.blnLopast == true && _root.mcBall._y <= _loc3_ + 20 && _root.mcBall._x >= _loc5_ - 20)
         {
            _root.vx -= 1.3;
            _root.vy = Math.abs(_root.vy);
         }
         if(_root.mcBall._y <= _loc3_ && _root.mcBall._x >= _loc5_ - 10)
         {
            _root.posBallX = 365;
            _root.posBallY = 230;
            _root.mcBall._x = 365;
            _root.mcBall._y = 230;
            _root.vy += 1.5;
            _root.vx = 0.01;
         }
         else if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_;
            _root.vy *= -1;
            sndWall.start(0);
         }
         break;
      case 204:
         if(_root.blnLopast == true && _root.mcBall._y <= _loc3_ + 20 && _root.mcBall._x <= _loc2_ + 20)
         {
            _root.vx -= 1.3;
            Math.abs(_root.vy);
         }
         if(_root.mcBall._y <= _loc3_ && _root.mcBall._x <= _loc2_ + 10)
         {
            _root.posBallX = 365;
            _root.posBallY = 230;
            _root.mcBall._x = 365;
            _root.mcBall._y = 230;
            _root.vy += 1.5;
            _root.vx = 0.01;
         }
         else if(_root.mcBall._y <= _loc3_)
         {
            _root.mcBall._y = _loc3_;
            _root.vy *= -1;
            sndWall.start(0);
         }
      case 205:
         if(_root.mcBall._x >= _loc5_ && _root.mcBall._y <= _loc3_ && _root.vx > 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
      case 206:
         if(_root.mcBall._x <= _loc2_ && _root.mcBall._y <= _loc3_ && _root.vx < 0 && _root.vy < 0)
         {
            _root.vx *= -1;
            sndWall.start(0);
            _root.vy *= -1;
         }
   }
}
function moveBall()
{
   _root.Timer.SetInterval(movesBall, 20);
}
function movesBall()
{
   if(_root.numKick <= 9)
   {
      _root.mcPresent.stupidPlayer.text = " ";
   }
   _root.blnKick = false;
   if(_root.stopBall(_root.vx, _root.vy) == true)
   {
      _root.Timer.ClearInterval();
      if(_root.numKick > 9)
      {
         stop();
         _root.mcPresent.stupidPlayer.text = _global.textStupidPlayer;
         strokeLimit.start(0.5, 0);
         _root.mcLuse2._x = -30;
         _root.mcLuse3._x = -40;
         _root.mcLuse4._x = -50;
         _root.nextClip();
      }
      else
      {
         trace("ball stoped");
         cnt = 0;
         for(_loc3_ = 1; _loc3_ < 18; _loc3_++)
         {
            if(_root.mcPresent["txt" + _loc3_] != "-")
            {
               cnt += Number(_root.mcPresent["txt" + _loc3_]);
            }
         }
         cnt += _root.numKick;
         _root.mcPresent.txtTotal = cnt;
         _root.Total = 180 - cnt;
         _root.blnKick = true;
         _root.setDirection();
      }
   }
   if(_root.getPull())
   {
      switch(_root.numSector)
      {
         case 2:
            if(_root.blnTemp == true)
            {
               _root.blnTemp = false;
               _root.vy = -Math.abs(_root.vy);
               switch(_root.numLose)
               {
                  case 1:
                     _root.mcBall._x = 410;
                     _root.mcBall._y = 270;
                     _root.posBallX = 410;
                     _root.posBallY = 270;
                     _root.vx = 0.01;
                     _root.vy = -Math.abs(_root.vy) - 1.3;
                     break;
                  case 2:
                     _root.mcBall._x = 370;
                     _root.mcBall._y = 270;
                     _root.posBallX = 370;
                     _root.posBallY = 270;
                     _root.vx = -0.02;
                     _root.vy = -Math.abs(_root.vy) - 1.8;
                     break;
                  case 3:
                     _root.mcBall._x = 415;
                     _root.mcBall._y = 270;
                     _root.posBallX = 415;
                     _root.posBallY = 270;
                     _root.vx *= 0;
                     _root.vy = -Math.abs(_root.vy) - 1.8;
                     break;
               }
            }
            else
            {
               golfBall.start(1.7, 0);
               _root.mcBall._x = _root.mcLuse._x;
               _root.mcBall._y = _root.mcLuse._y;
               _root.Timer.ClearInterval();
               _root.mcLuse2._x = -30;
               _root.mcLuse3._x = -40;
               _root.mcLuse4._x = -50;
               _root.nextClip();
            }
            break;
         default:
            golfBall.start(1.7, 0);
            _root.mcBall._x = _root.mcLuse._x;
            _root.mcBall._y = _root.mcLuse._y;
            _root.Timer.ClearInterval();
            _root.nextClip();
      }
   }
   else
   {
      for(_loc3_ = 0; _loc3_ < _root.t2; _loc3_++)
      {
         _root.boundsBall(_root.typeOfPole);
         _root.typeOfPole = _root.poleType(_root.mcBall._x, _root.mcBall._y);
         _root.posBallX = _root.mcBall._x;
         _root.posBallY = _root.mcBall._y;
         _root.vx *= 0.949;
         _root.vy *= 0.949;
         _root.mcBall._x += _root.vx;
         _root.mcBall._y += _root.vy;
      }
   }
}
function setBall()
{
   _root.Timer.ClearInterval();
   _root.Timer.SetInterval(_root.setBalls, 1);
}
function setBalls()
{
   if(_root.blnPause)
   {
      Mouse.show();
      return;
   }
   else
   {
      Mouse.show();
   }
   _root.mcBall._visible = true;
   _root.mcHole._x = _xmouse;
   _root.mcHole._y = _ymouse;
   _root.mcBall._x = _xmouse;
   _root.mcBall._y = _ymouse;
   switch(_root.numSector)
   {
      case 1:
         if(_root.mcBall._x < 305)
         {
            _root.mcBall._x = 305;
         }
         if(_root.mcBall._x > 375)
         {
            _root.mcBall._x = 375;
         }
         if(_root.mcBall._y < 385)
         {
            _root.mcBall._y = 385;
         }
         if(_root.mcBall._y > 415)
         {
            _root.mcBall._y = 415;
         }
         break;
      case 2:
         if(_root.mcBall._x < 215)
         {
            _root.mcBall._x = 215;
         }
         if(_root.mcBall._x > 246)
         {
            _root.mcBall._x = 246;
         }
         if(_root.mcBall._y < 375)
         {
            _root.mcBall._y = 375;
         }
         if(_root.mcBall._y > 425)
         {
            _root.mcBall._y = 425;
         }
         break;
      case 3:
         if(_root.mcBall._x < 345)
         {
            _root.mcBall._x = 345;
         }
         if(_root.mcBall._x > 415)
         {
            _root.mcBall._x = 415;
         }
         if(_root.mcBall._y < 185)
         {
            _root.mcBall._y = 185;
         }
         if(_root.mcBall._y > 215)
         {
            _root.mcBall._y = 215;
         }
         break;
      case 4:
         if(_root.mcBall._x < 205)
         {
            _root.mcBall._x = 205;
         }
         if(_root.mcBall._x > 235)
         {
            _root.mcBall._x = 235;
         }
         if(_root.mcBall._y < 185)
         {
            _root.mcBall._y = 185;
         }
         if(_root.mcBall._y > 255)
         {
            _root.mcBall._y = 255;
         }
         break;
      case 5:
         if(_root.mcBall._x < 235)
         {
            _root.mcBall._x = 235;
         }
         if(_root.mcBall._x > 285)
         {
            _root.mcBall._x = 285;
         }
         if(_root.mcBall._y < 345)
         {
            _root.mcBall._y = 345;
         }
         if(_root.mcBall._y > 375)
         {
            _root.mcBall._y = 375;
         }
         break;
      case 6:
         if(_root.mcBall._x < 445)
         {
            _root.mcBall._x = 445;
         }
         if(_root.mcBall._x > 495)
         {
            _root.mcBall._x = 495;
         }
         if(_root.mcBall._y < 350)
         {
            _root.mcBall._y = 350;
         }
         if(_root.mcBall._y > 420)
         {
            _root.mcBall._y = 420;
         }
         break;
      case 7:
         if(_root.mcBall._x < 350)
         {
            _root.mcBall._x = 350;
         }
         if(_root.mcBall._x > 420)
         {
            _root.mcBall._x = 420;
         }
         if(_root.mcBall._y < 390)
         {
            _root.mcBall._y = 390;
         }
         if(_root.mcBall._y > 420)
         {
            _root.mcBall._y = 420;
         }
         break;
      case 8:
         if(_root.mcBall._x < 485)
         {
            _root.mcBall._x = 485;
         }
         if(_root.mcBall._x > 515)
         {
            _root.mcBall._x = 515;
         }
         if(_root.mcBall._y < 375)
         {
            _root.mcBall._y = 375;
         }
         if(_root.mcBall._y > 425)
         {
            _root.mcBall._y = 425;
         }
         break;
      case 9:
         if(_root.mcBall._x < 325)
         {
            _root.mcBall._x = 325;
         }
         if(_root.mcBall._x > 395)
         {
            _root.mcBall._x = 395;
         }
         if(_root.mcBall._y < 385)
         {
            _root.mcBall._y = 385;
         }
         if(_root.mcBall._y > 415)
         {
            _root.mcBall._y = 415;
         }
         break;
      case 10:
         if(_root.mcBall._x < 245)
         {
            _root.mcBall._x = 245;
         }
         if(_root.mcBall._x > 275)
         {
            _root.mcBall._x = 275;
         }
         if(_root.mcBall._y < 335)
         {
            _root.mcBall._y = 335;
         }
         if(_root.mcBall._y > 395)
         {
            _root.mcBall._y = 395;
         }
         break;
      case 11:
         if(_root.mcBall._x < 245)
         {
            _root.mcBall._x = 245;
         }
         if(_root.mcBall._x > 275)
         {
            _root.mcBall._x = 275;
         }
         if(_root.mcBall._y < 215)
         {
            _root.mcBall._y = 215;
         }
         if(_root.mcBall._y > 265)
         {
            _root.mcBall._y = 265;
         }
         break;
      case 12:
         if(_root.mcBall._x < 175)
         {
            _root.mcBall._x = 175;
         }
         if(_root.mcBall._x > 225)
         {
            _root.mcBall._x = 225;
         }
         if(_root.mcBall._y < 285)
         {
            _root.mcBall._y = 285;
         }
         if(_root.mcBall._y > 355)
         {
            _root.mcBall._y = 355;
         }
         break;
      case 13:
         if(_root.mcBall._x < 335)
         {
            _root.mcBall._x = 335;
         }
         if(_root.mcBall._x > 385)
         {
            _root.mcBall._x = 385;
         }
         if(_root.mcBall._y < 385)
         {
            _root.mcBall._y = 385;
         }
         if(_root.mcBall._y > 415)
         {
            _root.mcBall._y = 415;
         }
         break;
      case 14:
         if(_root.mcBall._x < 365)
         {
            _root.mcBall._x = 365;
         }
         if(_root.mcBall._x > 435)
         {
            _root.mcBall._x = 435;
         }
         if(_root.mcBall._y < 425)
         {
            _root.mcBall._y = 425;
         }
         if(_root.mcBall._y > 455)
         {
            _root.mcBall._y = 455;
         }
         break;
      case 15:
         if(_root.mcBall._x < 320)
         {
            _root.mcBall._x = 320;
         }
         if(_root.mcBall._x > 365)
         {
            _root.mcBall._x = 365;
         }
         if(_root.mcBall._y < 185)
         {
            _root.mcBall._y = 185;
         }
         if(_root.mcBall._y > 210)
         {
            _root.mcBall._y = 210;
         }
         break;
      case 16:
         if(_root.mcBall._x < 260)
         {
            _root.mcBall._x = 260;
         }
         if(_root.mcBall._x > 305)
         {
            _root.mcBall._x = 305;
         }
         if(_root.mcBall._y < 285)
         {
            _root.mcBall._y = 285;
         }
         if(_root.mcBall._y > 310)
         {
            _root.mcBall._y = 310;
         }
         break;
      case 17:
         if(_root.mcBall._x < 165)
         {
            _root.mcBall._x = 165;
         }
         if(_root.mcBall._x > 190)
         {
            _root.mcBall._x = 190;
         }
         if(_root.mcBall._y < 245)
         {
            _root.mcBall._y = 245;
         }
         if(_root.mcBall._y > 275)
         {
            _root.mcBall._y = 275;
         }
         break;
      case 18:
         if(_root.mcBall._x < 475)
         {
            _root.mcBall._x = 475;
         }
         if(_root.mcBall._x > 500)
         {
            _root.mcBall._x = 500;
         }
         if(_root.mcBall._y < 280)
         {
            _root.mcBall._y = 280;
         }
         if(_root.mcBall._y > 325)
         {
            _root.mcBall._y = 325;
         }
         break;
   }
}
function setDirection()
{
   _root.Timer.SetInterval(setDirections, 1);
}
function setDirections()
{
   if(blnPause == true)
   {
      return;
   }
   var _loc4_ = _root.mcBall._x - _xmouse;
   var _loc5_ = _root.mcBall._y - _ymouse;
   var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_);
   if(_loc2_ > 160)
   {
      _loc2_ = 160;
      _root.mcLine._visible = false;
      Mouse.show();
      _root.mcPool._visible = false;
      if(_root.blnKick == true)
      {
         _root.blnKick = false;
      }
   }
   else
   {
      Mouse.hide();
      _root.mcLine._visible = true;
      _root.mcPool._visible = true;
      _root.mcPool.gotoAndPlay(1);
      if(_root.blnKick == false)
      {
         _root.blnKick = true;
      }
   }
   _root.tf1 = " " + _loc2_;
   var _loc3_ = Math.atan(_loc5_ / _loc4_) * 180 / 3.141592653589793 - 90;
   if(_loc4_ > 0)
   {
      _loc3_ += 180;
   }
   if(_loc4_ == 0)
   {
      _loc3_ = 0;
      if(_loc5_ > 0)
      {
         _loc3_ = 180;
      }
   }
   _root.mcLine._x = _root.mcBall._x;
   _root.mcLine._y = _root.mcBall._y;
   _root.mcLine._rotation = 0;
   _root.mcLine.arrowLength._height = _loc2_;
   _root.mcLine.arrowHead._y = -_loc2_;
   _root.mcLine._rotation = _loc3_;
   _root.mcPool._x = _loc2_ * Math.cos((_loc3_ + 90) / 180 * 3.141592653589793) + _root.mcBall._x;
   _root.mcPool._y = _loc2_ * Math.sin((_loc3_ + 90) / 180 * 3.141592653589793) + _root.mcBall._y;
   _root.mcPool._rotation = _loc3_;
   _root.mcBar.mcDr._x = _loc2_ * 1.17875;
}
function nextClip()
{
   switch(_root.numSector)
   {
      case 1:
         gotoAndPlay(4);
         break;
      case 2:
         gotoAndPlay(22);
         break;
      case 3:
         gotoAndPlay(42);
         break;
      case 4:
         gotoAndPlay(62);
         break;
      case 5:
         gotoAndPlay(82);
         break;
      case 6:
         gotoAndPlay(102);
         break;
      case 7:
         gotoAndPlay(122);
         break;
      case 8:
         gotoAndPlay(142);
         break;
      case 9:
         gotoAndPlay(162);
         break;
      case 10:
         gotoAndPlay(182);
         break;
      case 11:
         gotoAndPlay(202);
         break;
      case 12:
         gotoAndPlay(222);
         break;
      case 13:
         gotoAndPlay(242);
         break;
      case 14:
         gotoAndPlay(262);
         break;
      case 15:
         gotoAndPlay(282);
         break;
      case 16:
         gotoAndPlay(302);
         break;
      case 17:
         gotoAndPlay(322);
         break;
      case 18:
         gotoAndStop(342);
         break;
   }
}
function backClip()
{
   switch(numSector)
   {
      case 1:
         _root.mcLuse._x = 300;
         _root.mcLuse._y = 170;
         Detect = false;
         blnKick = true;
         _root.setBall();
         break;
      case 2:
         gotoAndPlay(4);
         break;
      case 3:
         gotoAndPlay(22);
         break;
      case 4:
         gotoAndPlay(42);
         break;
      case 5:
         gotoAndPlay(62);
         break;
      case 6:
         gotoAndPlay(82);
         break;
      case 7:
         gotoAndPlay(102);
         break;
      case 8:
         gotoAndPlay(122);
         break;
      case 9:
         gotoAndPlay(142);
         break;
      case 10:
         gotoAndPlay(162);
         break;
      case 11:
         gotoAndPlay(182);
         break;
      case 12:
         gotoAndPlay(202);
         break;
      case 13:
         gotoAndPlay(222);
         break;
      case 14:
         gotoAndPlay(242);
         break;
      case 15:
         gotoAndPlay(262);
         break;
      case 16:
         gotoAndPlay(282);
         break;
      case 17:
         gotoAndPlay(302);
         break;
      case 18:
         gotoAndStop(322);
         break;
   }
}
function delay()
{
   if(_root.ind > 30)
   {
      _root.Timer.ClearInterval();
      _root.play();
   }
   else
   {
      _root.ind += 5;
   }
}
function createField()
{
   Glevel = 100;
   for(var _loc3_ = 0; _loc3_ < 20; _loc3_++)
   {
      for(_loc2_ = 0; _loc2_ < 15; _loc2_++)
      {
         if(arrPole[_loc2_][_loc3_] == 16 || arrPole[_loc2_][_loc3_] == 18 || arrPole[_loc2_][_loc3_] == 35 || arrPole[_loc2_][_loc3_] == 181)
         {
            Glevel++;
            mcSection.attachMovie("mcRGrass", "mcGrass" + Glevel, Glevel);
            mcSection["mcGrass" + Glevel]._width = 40;
            mcSection["mcGrass" + Glevel]._height = 40;
            mcSection["mcGrass" + Glevel]._x = _loc3_ * 40;
            mcSection["mcGrass" + Glevel]._y = _loc2_ * 40;
         }
         else if(arrPole[_loc2_][_loc3_] == 20 || arrPole[_loc2_][_loc3_] == 22 || arrPole[_loc2_][_loc3_] == 36 || arrPole[_loc2_][_loc3_] == 140)
         {
            Glevel++;
            mcSection.attachMovie("mcDGrass", "mcGrass" + Glevel, Glevel);
            mcSection["mcGrass" + Glevel]._width = 40;
            mcSection["mcGrass" + Glevel]._height = 40;
            mcSection["mcGrass" + Glevel]._x = _loc3_ * 40;
            mcSection["mcGrass" + Glevel]._y = _loc2_ * 40;
         }
         else if(arrPole[_loc2_][_loc3_] == 17 || arrPole[_loc2_][_loc3_] == 19 || arrPole[_loc2_][_loc3_] == 191)
         {
            Glevel++;
            mcSection.attachMovie("mcLGrass", "mcGrass" + Glevel, Glevel);
            mcSection["mcGrass" + Glevel]._width = 40;
            mcSection["mcGrass" + Glevel]._height = 40;
            mcSection["mcGrass" + Glevel]._x = _loc3_ * 40;
            mcSection["mcGrass" + Glevel]._y = _loc2_ * 40;
         }
         else if(arrPole[_loc2_][_loc3_] == 21 || arrPole[_loc2_][_loc3_] == 23 || arrPole[_loc2_][_loc3_] == 41 || arrPole[_loc2_][_loc3_] == 141)
         {
            Glevel++;
            mcSection.attachMovie("mcUGrass", "mcGrass" + Glevel, Glevel);
            mcSection["mcGrass" + Glevel]._width = 40;
            mcSection["mcGrass" + Glevel]._height = 40;
            mcSection["mcGrass" + Glevel]._x = _loc3_ * 40;
            mcSection["mcGrass" + Glevel]._y = _loc2_ * 40;
         }
         else if(arrPole[_loc2_][_loc3_] != 0)
         {
            Glevel++;
            mcSection.attachMovie("mcGrass", "mcGrass" + Glevel, Glevel);
            mcSection["mcGrass" + Glevel]._width = 40;
            mcSection["mcGrass" + Glevel]._height = 40;
            mcSection["mcGrass" + Glevel]._x = _loc3_ * 40;
            mcSection["mcGrass" + Glevel]._y = _loc2_ * 40;
         }
      }
   }
   Glevel = Glevel;
   Glevel++;
   mcSection.attachMovie("mcDarkGrass", "mcDarkGrass", Glevel);
   switch(_root.numSector)
   {
      case 1:
         mcSection.mcDarkGrass._width = 80;
         mcSection.mcDarkGrass._height = 40;
         mcSection.mcDarkGrass._x = 300;
         mcSection.mcDarkGrass._y = 380;
         break;
      case 2:
         mcSection.mcDarkGrass._width = 41;
         mcSection.mcDarkGrass._height = 60;
         mcSection.mcDarkGrass._x = 210;
         mcSection.mcDarkGrass._y = 370;
         break;
      case 3:
         mcSection.mcDarkGrass._width = 80;
         mcSection.mcDarkGrass._height = 40;
         mcSection.mcDarkGrass._x = 340;
         mcSection.mcDarkGrass._y = 180;
         break;
      case 4:
         mcSection.mcDarkGrass._width = 40;
         mcSection.mcDarkGrass._height = 80;
         mcSection.mcDarkGrass._x = 200;
         mcSection.mcDarkGrass._y = 180;
         break;
      case 5:
         mcSection.mcDarkGrass._width = 60;
         mcSection.mcDarkGrass._height = 40;
         mcSection.mcDarkGrass._x = 230;
         mcSection.mcDarkGrass._y = 340;
         break;
      case 6:
         mcSection.mcDarkGrass._width = 60;
         mcSection.mcDarkGrass._height = 80;
         mcSection.mcDarkGrass._x = 440;
         mcSection.mcDarkGrass._y = 345;
         break;
      case 7:
         mcSection.mcDarkGrass._width = 80;
         mcSection.mcDarkGrass._height = 40;
         mcSection.mcDarkGrass._x = 345;
         mcSection.mcDarkGrass._y = 385;
         break;
      case 8:
         mcSection.mcDarkGrass._width = 40;
         mcSection.mcDarkGrass._height = 60;
         mcSection.mcDarkGrass._x = 480;
         mcSection.mcDarkGrass._y = 370;
         break;
      case 9:
         mcSection.mcDarkGrass._width = 80;
         mcSection.mcDarkGrass._height = 40;
         mcSection.mcDarkGrass._x = 320;
         mcSection.mcDarkGrass._y = 380;
         break;
      case 10:
         mcSection.mcDarkGrass._width = 40;
         mcSection.mcDarkGrass._height = 70;
         mcSection.mcDarkGrass._x = 240;
         mcSection.mcDarkGrass._y = 333;
         break;
      case 11:
         mcSection.mcDarkGrass._width = 40;
         mcSection.mcDarkGrass._height = 60;
         mcSection.mcDarkGrass._x = 240;
         mcSection.mcDarkGrass._y = 210;
         break;
      case 12:
         mcSection.mcDarkGrass._width = 60;
         mcSection.mcDarkGrass._height = 80;
         mcSection.mcDarkGrass._x = 170;
         mcSection.mcDarkGrass._y = 280;
         break;
      case 13:
         mcSection.mcDarkGrass._width = 60;
         mcSection.mcDarkGrass._height = 40;
         mcSection.mcDarkGrass._x = 330;
         mcSection.mcDarkGrass._y = 380;
         break;
      case 14:
         mcSection.mcDarkGrass._width = 80;
         mcSection.mcDarkGrass._height = 40;
         mcSection.mcDarkGrass._x = 360;
         mcSection.mcDarkGrass._y = 420;
         break;
      case 15:
         mcSection.mcDarkGrass._width = 55;
         mcSection.mcDarkGrass._height = 35;
         mcSection.mcDarkGrass._x = 315;
         mcSection.mcDarkGrass._y = 180;
         break;
      case 16:
         mcSection.mcDarkGrass._width = 55;
         mcSection.mcDarkGrass._height = 35;
         mcSection.mcDarkGrass._x = 255;
         mcSection.mcDarkGrass._y = 280;
         break;
      case 17:
         mcSection.mcDarkGrass._width = 35;
         mcSection.mcDarkGrass._height = 40;
         mcSection.mcDarkGrass._x = 160;
         mcSection.mcDarkGrass._y = 240;
         break;
      case 18:
         mcSection.mcDarkGrass._width = 35;
         mcSection.mcDarkGrass._height = 55;
         mcSection.mcDarkGrass._x = 470;
         mcSection.mcDarkGrass._y = 275;
         break;
   }
   Blevel = Glevel;
   for(_loc3_ = 0; _loc3_ < 20; _loc3_++)
   {
      for(_loc2_ = 0; _loc2_ < 15; _loc2_++)
      {
         switch(arrPole[_loc2_][_loc3_])
         {
            case 1:
               if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ - 1][_loc3_] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard15", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_] != 0)
               {
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard13", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               if(arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard9", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard12", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               break;
            case 2:
               if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0 && arrPole[_loc2_ - 1][_loc3_] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard7", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_] != 0)
               {
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard11", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard16", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard14", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               break;
            case 3:
            case 100:
               if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard10", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard12", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               if(arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard17", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard13", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               break;
            case 4:
            case 101:
               if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard18", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard14", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard8", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard11", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               break;
            case 5:
               if(arrPole[_loc2_ - 1][_loc3_] != 0 && numSector == 9)
               {
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ - 1][_loc3_ + 1] == 0 || arrPole[_loc2_ + 1][_loc3_] != 0 && numSector == 8)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard24", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ - 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard25", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_] != 37)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard3", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               break;
            case 6:
               if(arrPole[_loc2_ + 1][_loc3_] != 0 && numSector == 9)
               {
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0 && arrPole[_loc2_ + 1][_loc3_] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard7", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0 && arrPole[_loc2_ + 1][_loc3_] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard23", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard4", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               break;
            case 7:
            case 71:
            case 73:
               if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard20", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ - 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard19", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ - 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard5", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               break;
            case 8:
            case 81:
            case 83:
               if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ + 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard21", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard22", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ + 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard6", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               break;
            case 9:
               break;
            case 10:
               Blevel++;
               mcSection.attachMovie("mcBoard6", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard11", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard7", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               break;
            case 12:
               Blevel++;
               mcSection.attachMovie("mcBoard27", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               if(arrPole[_loc2_ - 1][_loc3_ + 1] != 0 && arrPole[_loc2_ - 1][_loc3_] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard11", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard7", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               if(arrPole[_loc2_ + 1][_loc3_ + 1] != 0 && arrPole[_loc2_ + 1][_loc3_] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard13", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 10;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard17", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               break;
            case 13:
               if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ - 1][_loc3_] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard13", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard15", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               if(arrPole[_loc2_ + 1][_loc3_ + 1] != 0 && arrPole[_loc2_ + 1][_loc3_] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard11", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 10;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard8", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               Blevel++;
               mcSection.attachMovie("mcBoard28", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               break;
            case 14:
               if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ - 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard5", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard19", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard20", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ + 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard6", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard22", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard21", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               break;
            case 15:
               if((arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ - 1][_loc3_ + 1] == 0 || arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ - 1][_loc3_ + 1] != 0 && arrPole[_loc2_ - 1][_loc3_]) && numSector != 4)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ - 1][_loc3_ + 1] != 0 && numSector != 4)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard4", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ - 1][_loc3_ + 1] == 0 && numSector != 4)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard24", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ - 1][_loc3_ + 1] != 0 && numSector != 4)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard25", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard3", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard26", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard23", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               break;
            case 16:
               if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard4", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               break;
            case 17:
               if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard24", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ - 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard25", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ - 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard4", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               }
               break;
            case 18:
               if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard26", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard23", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard3", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               break;
            case 19:
               if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard26", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard23", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               else if(arrPole[_loc2_ + 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ + 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard3", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               }
               break;
            case 20:
               if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard20", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ - 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard19", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_ + 1][_loc3_ - 1] != 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard5", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               break;
            case 21:
               Blevel++;
               if(arrPole[_loc2_ - 1][_loc3_ - 1] != 0 && arrPole[_loc2_][_loc3_ - 1] == 0 && arrPole[_loc2_ + 1][_loc3_ - 1] == 0)
               {
                  mcSection.attachMovie("mcBoard20", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else
               {
                  mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               break;
            case 22:
               if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0 && arrPole[_loc2_ + 1][_loc3_ + 1] == 0)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               else
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard5", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               }
               break;
            case 23:
               Blevel++;
               mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               break;
            case 32:
               if(numSector == 8 || numSector == 10)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 30;
                  if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0)
                  {
                     Blevel++;
                     mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                     mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                     mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
                  }
                  else
                  {
                     Blevel++;
                     mcSection.attachMovie("mcBoard12", "mcBoard" + Blevel, Blevel);
                     mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                     mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
                  }
               }
               if(numSector == 3 || numSector == 7 || numSector == 9 || numSector == 15)
               {
                  Blevel++;
                  mcSection.attachMovie("mcMBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 30;
                  if(arrPole[_loc2_ - 1][_loc3_ - 1] == 0)
                  {
                     Blevel++;
                     mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                     mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                     mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
                  }
                  else
                  {
                     Blevel++;
                     mcSection.attachMovie("mcBoard12", "mcBoard" + Blevel, Blevel);
                     mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
                     mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
                  }
               }
               break;
            case 33:
               if(numSector == 8 || numSector == 10)
               {
                  Blevel++;
                  mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 30;
                  if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
                  {
                     Blevel++;
                     mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                     mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                     mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
                  }
                  else
                  {
                     Blevel++;
                     mcSection.attachMovie("mcBoard14", "mcBoard" + Blevel, Blevel);
                     mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                     mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
                  }
               }
               if(numSector == 3 || numSector == 7 || numSector == 9 || numSector == 15)
               {
                  Blevel++;
                  mcSection.attachMovie("mcMBoard1", "mcBoard" + Blevel, Blevel);
                  mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
                  mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 30;
                  if(arrPole[_loc2_ - 1][_loc3_ + 1] == 0)
                  {
                     Blevel++;
                     mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
                     mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                     mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
                  }
                  else
                  {
                     Blevel++;
                     mcSection.attachMovie("mcBoard14", "mcBoard" + Blevel, Blevel);
                     mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
                     mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
                  }
               }
               break;
            case 37:
               Blevel++;
               mcSection.attachMovie("mcMBoard1", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 30;
               break;
            case 44:
               Blevel++;
               mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               break;
            case 45:
               Blevel++;
               mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 10;
               break;
            case 46:
               Blevel++;
               mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 10;
               break;
            case 51:
               Blevel++;
               mcSection.attachMovie("mcBoard24", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               break;
            case 61:
               Blevel++;
               mcSection.attachMovie("mcBoard26", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 40;
               break;
            case 72:
               Blevel++;
               mcSection.attachMovie("mcBoard2", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40;
               break;
            case 181:
            case 191:
               Blevel++;
               mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 + 30;
               break;
            case 201:
               Blevel++;
               mcSection.attachMovie("mcBoard15", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               Blevel++;
               mcSection.attachMovie("mcBoard9", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 + 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               break;
            case 202:
               Blevel++;
               mcSection.attachMovie("mcBoard7", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               Blevel++;
               mcSection.attachMovie("mcBoard16", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40 - 10;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               break;
            case 203:
            case 204:
               Blevel++;
               mcSection.attachMovie("mcBoard1", "mcBoard" + Blevel, Blevel);
               mcSection["mcBoard" + Blevel]._x = _loc3_ * 40;
               mcSection["mcBoard" + Blevel]._y = _loc2_ * 40 - 10;
               break;
         }
      }
   }
}
function clearField()
{
   _root.mcLuse._visible = false;
   for(var _loc2_ = 100; _loc2_ <= Glevel; _loc2_++)
   {
      mcSection["mcGrass" + _loc2_].removeMovieClip();
   }
   mcSection.mcDarkGrass.removeMovieClip();
   for(_loc2_ = Glevel + 1; _loc2_ <= Blevel; _loc2_++)
   {
      mcSection["mcBoard" + _loc2_].removeMovieClip();
   }
}
function getReplayHole()
{
   if(_root._currentframe == 3 || _root._currentframe == 21 || _root._currentframe == 41 || _root._currentframe == 61 || _root._currentframe == 81 || _root._currentframe == 101 || _root._currentframe == 121 || _root._currentframe == 141 || _root._currentframe == 161 || _root._currentframe == 181 || _root._currentframe == 201 || _root._currentframe == 221 || _root._currentframe == 241 || _root._currentframe == 261 || _root._currentframe == 281 || _root._currentframe == 301 || _root._currentframe == 321 || _root._currentframe == 341)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function playAgayn()
{
   _root.grFont._visible = false;
   _root.grBackFont._visible = false;
   _root.btnPlayGame._visible = false;
   _root.mcText._visible = false;
   _root.mcBackGround._visible = true;
   _root.mcBall._visible = true;
   _root.mcLuse._visible = true;
   _root.mcFirst.stop();
   _root.mcFirst._visible = false;
   _root.blnGame = true;
   _root.Home._visible = true;
   _root.mcLuse._x = 220;
   _root.mcLuse._y = 170;
   _root.createField();
   _root.mcRoads._visible = true;
   _root.mcPresent.Result.txtResultWin = "";
   _root.mcPresent.Result.txtResult = "";
   _root.mcFirstNum._visible = true;
   _root.mcBar._visible = true;
   _root.blnPlayAgayn = false;
   _root.Timer.ClearInterval();
   _root.setBall();
}
var cnt = 0;
sndHole = new Sound("sndConrolling");
sndClapping = new Sound("sndConrolling");
sndClapping.attachSound("golfBall");
sndStroke = new Sound("sndConrolling");
golfBall = new Sound("sndConrolling");
sndWall = new Sound("sndConrolling");
sndWall.attachSound("wall");
sndHappy = new Sound("sndConrolling");
sndHole.attachSound("shole");
sndStroke.attachSound("stroke");
sndHappy.attachSound("weryhappy");
strokeLimit = new Sound("sndConrolling");
strokeLimit.attachSound("strokeLimit");
holeInOne = new Sound("sndConrolling");
holeInOne.attachSound("holeInOne");
this.onEnterFrame = function()
{
   _root.toFixBug++;
};
mcRoads._visible = false;
mcFirstNum._visible = false;
var ind = 0;
var numSpiral = 0;
var numLose = 0;
var blnGame = false;
var blnGame2 = false;
var blnLopast = false;
var t2 = 0.5;
for(var i = 1; i <= 18; i++)
{
   _root.mcPresent["txt" + i] = "-";
}
var numSector = 1;
var typeOfPole = 0;
var posBallX = 300;
var posBallY = 370;
var rad = PI / 180;
var Detect = false;
var blnKick = true;
var dx;
var dy;
var vx = 0;
var vy = 0;
var blnTemp;
var numSpr;
_root.mcPresent.Result._visible = true;
_root.mcPresent.Over._visible = false;
var txtHole = "HOLE IN ONE!";
var txtGotPar = "YOU GOT PAR!";
var txtWere = "YOU WERE ";
var txtUnder = " UNDER PAR!";
var txtOver = " OVER PAR!";
var txtStroke = " STROKE";
var txtStrokes = " STROKES";
var txtGet = "FINAL SCORE: ";
var txtGameOver = "";
var numKick = 0;
var numDone = 3;
arrPoint = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.mcPresent._visible = false;
_root.mcBar._visible = false;
clipInit();
if(_root.blnPlayAgayn == true)
{
   playAgayn();
}
stop();
var toFixBug = 0;
var obj:Object /*: name */ = {};
arrPole = new Array();
_root.arrPole[0] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[1] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[2] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[3] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[4] = new Array(0, 0, 0, 0, 0, 0, 0, 2, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[5] = new Array(0, 0, 0, 0, 0, 0, 0, 3, 96, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[6] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[7] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[8] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[9] = new Array(0, 0, 0, 0, 0, 0, 0, 2, 95, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[10] = new Array(0, 0, 0, 0, 0, 0, 0, 3, 6, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[11] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[12] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[13] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.arrPole[14] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
_root.mcBall._visible = false;
_root.mcLuse._visible = false;
_root.mcLuse2._x = -10;
_root.mcLuse3._x = -10;
_root.mcLuse4._x = -10;
_root.mcBackGround._visible = false;
_root.Home._visible = false;
_root.grFont._visible = false;
_root.grBackFont._visible = false;
_root.btnPlayGame._visible = false;
_root.mcText._visible = false;
_root.mcBackGround._visible = true;
_root.mcBall._visible = true;
_root.mcLuse._visible = true;
_root.mcFirst._visible = false;
_root.blnGame = true;
_root.Home._visible = true;
_root.mcLuse._x = 300;
_root.mcLuse._y = 220;
_root.createField();
_root.mcRoads._visible = true;
_root.mcFirstNum._visible = true;
_root.mcBar._visible = true;
_root.setBall();
_root.mcPresent._visible = false;
stop();
