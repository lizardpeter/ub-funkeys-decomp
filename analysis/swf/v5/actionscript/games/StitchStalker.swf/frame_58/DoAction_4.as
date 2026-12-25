function nextScreen()
{
   changePosition();
   if(YoCar.y == startY && YoCar.x == startX)
   {
      YoCar.showMe();
      closeWay();
   }
   else
   {
      YoCar.hideMe();
      selectWay();
   }
}
function changePosition()
{
   switch(oldBlock)
   {
      case "Up":
         YoCar.y++;
         break;
      case "Down":
         YoCar.y--;
         break;
      case "Right":
         YoCar.x--;
         break;
      case "Left":
         YoCar.x++;
      default:
         return;
   }
}
function closeWay()
{
   var _loc1_ = getBlockWays(arrMatrix[startY][startX]);
   var _loc3_ = MC_bugCar._x;
   var _loc2_ = MC_bugCar._y;
   var path;
   if(oldBlock == "Up")
   {
      oldnum_1 = 428;
      oldnum_2 = 300;
      oldnum_3 = 532;
      oldnum_4 = 205;
      if(_loc2_ > oldnum_1 && _loc1_[3])
      {
         var path = "Down";
      }
      if(_loc3_ > oldnum_3 && _loc1_[2])
      {
         var path = "Right";
      }
      if(_loc3_ < oldnum_2 && _loc1_[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Down")
   {
      if(_loc2_ < oldnum_4 && _loc1_[1])
      {
         var path = "Up";
      }
      if(_loc3_ > oldnum_3 && _loc1_[2])
      {
         var path = "Right";
      }
      if(_loc3_ < oldnum_2 && _loc1_[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Right")
   {
      if(_loc2_ > oldnum_1 && _loc1_[3])
      {
         var path = "Down";
      }
      if(_loc2_ < oldnum_3 && _loc1_[1])
      {
         var path = "Up";
      }
      if(_loc3_ < oldnum_2 && _loc1_[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Left")
   {
      if(_loc2_ > oldnum_1 && _loc1_[3])
      {
         var path = "Down";
      }
      if(_loc2_ < oldnum_3 && _loc1_[1])
      {
         var path = "Up";
      }
      if(_loc3_ > oldnum_4 && _loc1_[2])
      {
         var path = "Right";
      }
   }
   if(path == undefined)
   {
      var path = getFirstPath(_loc1_);
   }
   changeWay(path);
}
function selectWay()
{
   var _loc3_ = YoCar.x;
   var _loc2_ = YoCar.y;
   var _loc1_ = getBlockWays(arrMatrix[_loc2_][_loc3_]);
   var path;
   if(oldBlock == "Up")
   {
      if(_loc2_ < startY && _loc1_[3])
      {
         var path = "Down";
      }
      if(_loc3_ < startX && _loc1_[2])
      {
         var path = "Right";
      }
      if(_loc3_ > startX && _loc1_[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Down")
   {
      if(_loc2_ > startY && _loc1_[1])
      {
         var path = "Up";
      }
      if(_loc3_ < startX && _loc1_[2])
      {
         var path = "Right";
      }
      if(_loc3_ > startX && _loc1_[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Right")
   {
      if(_loc2_ < startY && _loc1_[3])
      {
         var path = "Down";
      }
      if(_loc2_ > startY && _loc1_[1])
      {
         var path = "Up";
      }
      if(_loc3_ > startX && _loc1_[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Left")
   {
      if(_loc2_ < startY && _loc1_[3])
      {
         var path = "Down";
      }
      if(_loc2_ > startY && _loc1_[1])
      {
         var path = "Up";
      }
      if(_loc3_ < startX && _loc1_[2])
      {
         var path = "Right";
      }
   }
   if(path == undefined)
   {
      var path = getFirstPath(_loc1_);
   }
   changeWay(path);
}
function getFirstPath(ways)
{
   var _loc2_ = ways;
   var _loc1_ = 0;
   while(_loc1_ < 4)
   {
      if(_loc2_[_loc1_] && arrPathItems[_loc1_] != oldBlock)
      {
         return arrPathItems[_loc1_];
      }
      _loc1_ = _loc1_ + 1;
   }
}
function changeWay(path)
{
   switch(path)
   {
      case "Up":
         if(oldBlock == "Down")
         {
            YoCar.moveDownToUp();
         }
         if(oldBlock == "Right")
         {
            YoCar.moveRightToUp();
         }
         if(oldBlock == "Left")
         {
            YoCar.moveLeftToUp();
         }
         oldBlock = "Down";
         break;
      case "Down":
         if(oldBlock == "Up")
         {
            YoCar.moveUpToDown();
         }
         if(oldBlock == "Right")
         {
            YoCar.moveRightToDown();
         }
         if(oldBlock == "Left")
         {
            YoCar.moveLeftToDown();
         }
         oldBlock = "Up";
         break;
      case "Right":
         if(oldBlock == "Down")
         {
            YoCar.moveDownToRight();
         }
         if(oldBlock == "Up")
         {
            YoCar.moveUpToRight();
         }
         if(oldBlock == "Left")
         {
            YoCar.moveLeftToRight();
         }
         oldBlock = "Left";
         break;
      case "Left":
         if(oldBlock == "Down")
         {
            YoCar.moveDownToLeft();
         }
         if(oldBlock == "Right")
         {
            YoCar.moveRightToLeft();
         }
         if(oldBlock == "Up")
         {
            YoCar.moveUpToLeft();
         }
         oldBlock = "Right";
   }
   Car.MC_Car.play();
}
function checkSamTimer()
{
   if(SamStopTimer.getCurrentTime() > 8 - numLevel)
   {
      YoCar.playMe();
      Car.MC_Car.MC_yosemiteCar.MC_car.gotoAndPlay("restore");
      SamStopTimer = null;
   }
}
Yosemite = function(x, y)
{
   attachMovie("MC_yosemite","Car",1000);
   Car._x = 400;
   Car._y = 300;
   this.x = x;
   this.y = y;
};
Yosemite.prototype.removeMe = function()
{
   Car.removeMovieClip();
   MC_legend.MC_yoMark._x = -1000;
};
Yosemite.prototype.showMe = function()
{
   Car._visible = true;
};
Yosemite.prototype.hideMe = function()
{
   Car._visible = false;
};
Yosemite.prototype.stopMe = function()
{
   Car.MC_Car.stop();
};
Yosemite.prototype.playMe = function()
{
   Car.MC_Car.play();
};
Yosemite.prototype.moveRightToLeft = function()
{
   Car.gotoAndStop(1);
   Car._xscale = 100;
   Car._yscale = 100;
};
Yosemite.prototype.moveLeftToRight = function()
{
   Car.gotoAndStop(1);
   Car._xscale = -100;
   Car._yscale = 100;
};
Yosemite.prototype.moveDownToUp = function()
{
   Car.gotoAndStop(2);
   Car._xscale = 100;
   Car._yscale = 100;
};
Yosemite.prototype.moveUpToDown = function()
{
   Car.gotoAndStop(2);
   Car._xscale = 100;
   Car._yscale = -100;
};
Yosemite.prototype.moveRightToDown = function()
{
   Car.gotoAndStop(4);
   Car._xscale = 100;
   Car._yscale = 100;
};
Yosemite.prototype.moveRightToUp = function()
{
   Car.gotoAndStop(4);
   Car._xscale = 100;
   Car._yscale = -100;
};
Yosemite.prototype.moveLeftToDown = function()
{
   Car.gotoAndStop(4);
   Car._xscale = -100;
   Car._yscale = 100;
};
Yosemite.prototype.moveLeftToUp = function()
{
   Car.gotoAndStop(4);
   Car._xscale = -100;
   Car._yscale = -100;
};
Yosemite.prototype.moveDownToRight = function()
{
   Car.gotoAndStop(3);
   Car._xscale = 100;
   Car._yscale = 100;
};
Yosemite.prototype.moveDownToLeft = function()
{
   Car.gotoAndStop(3);
   Car._xscale = -100;
   Car._yscale = 100;
};
Yosemite.prototype.moveUpToLeft = function()
{
   Car.gotoAndStop(3);
   Car._xscale = -100;
   Car._yscale = -100;
};
Yosemite.prototype.moveUpToRight = function()
{
   Car.gotoAndStop(3);
   Car._xscale = 100;
   Car._yscale = -100;
};
