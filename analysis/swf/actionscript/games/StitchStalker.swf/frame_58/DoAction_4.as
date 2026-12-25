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
   var _loc0_;
   var _loc2_;
   if(!(typeof (_loc0_ = oldBlock) != typeof (_loc2_ = "Up") ? false : _loc0_ == _loc2_))
   {
      if(!(typeof _loc0_ != typeof (_loc2_ = "Down") ? false : _loc0_ == _loc2_))
      {
         if(!(typeof _loc0_ != typeof (_loc2_ = "Right") ? false : _loc0_ == _loc2_))
         {
            if(typeof _loc0_ != typeof (_loc2_ = "Left") ? false : _loc0_ == _loc2_)
            {
               YoCar.x++;
            }
         }
         else
         {
            YoCar.x--;
         }
      }
      else
      {
         YoCar.y--;
      }
   }
   else
   {
      YoCar.y++;
   }
}
function closeWay()
{
   var ways = getBlockWays(arrMatrix[startY][startX]);
   var x = MC_bugCar._x;
   var y = MC_bugCar._y;
   var path;
   if(oldBlock == "Up")
   {
      oldnum_1 = 428;
      oldnum_2 = 300;
      oldnum_3 = 532;
      oldnum_4 = 205;
      if(oldnum_1 < y && ways[3])
      {
         var path = "Down";
      }
      if(oldnum_3 < x && ways[2])
      {
         var path = "Right";
      }
      if(x < oldnum_2 && ways[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Down")
   {
      if(y < oldnum_4 && ways[1])
      {
         var path = "Up";
      }
      if(oldnum_3 < x && ways[2])
      {
         var path = "Right";
      }
      if(x < oldnum_2 && ways[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Right")
   {
      if(oldnum_1 < y && ways[3])
      {
         var path = "Down";
      }
      if(y < oldnum_3 && ways[1])
      {
         var path = "Up";
      }
      if(x < oldnum_2 && ways[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Left")
   {
      if(oldnum_1 < y && ways[3])
      {
         var path = "Down";
      }
      if(y < oldnum_3 && ways[1])
      {
         var path = "Up";
      }
      if(oldnum_4 < x && ways[2])
      {
         var path = "Right";
      }
   }
   if(path == undefined)
   {
      var path = getFirstPath(ways);
   }
   changeWay(path);
}
function selectWay()
{
   var x = YoCar.x;
   var y = YoCar.y;
   var ways = getBlockWays(arrMatrix[y][x]);
   var path;
   if(oldBlock == "Up")
   {
      if(y < startY && ways[3])
      {
         var path = "Down";
      }
      if(x < startX && ways[2])
      {
         var path = "Right";
      }
      if(startX < x && ways[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Down")
   {
      if(startY < y && ways[1])
      {
         var path = "Up";
      }
      if(x < startX && ways[2])
      {
         var path = "Right";
      }
      if(startX < x && ways[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Right")
   {
      if(y < startY && ways[3])
      {
         var path = "Down";
      }
      if(startY < y && ways[1])
      {
         var path = "Up";
      }
      if(startX < x && ways[0])
      {
         var path = "Left";
      }
   }
   else if(oldBlock == "Left")
   {
      if(y < startY && ways[3])
      {
         var path = "Down";
      }
      if(startY < y && ways[1])
      {
         var path = "Up";
      }
      if(x < startX && ways[2])
      {
         var path = "Right";
      }
   }
   if(path == undefined)
   {
      var path = getFirstPath(ways);
   }
   changeWay(path);
}
function getFirstPath(ways)
{
   var i = 0;
   while(i < 4)
   {
      if(ways[i] && arrPathItems[i] != oldBlock)
      {
         return arrPathItems[i];
      }
      i++;
   }
}
function changeWay(path)
{
   var _loc0_;
   var _loc2_;
   if(!(typeof (_loc0_ = path) != typeof (_loc2_ = "Up") ? false : _loc0_ == _loc2_))
   {
      if(!(typeof _loc0_ != typeof (_loc2_ = "Down") ? false : _loc0_ == _loc2_))
      {
         if(!(typeof _loc0_ != typeof (_loc2_ = "Right") ? false : _loc0_ == _loc2_))
         {
            if(typeof _loc0_ != typeof (_loc2_ = "Left") ? false : _loc0_ == _loc2_)
            {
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
         }
         else
         {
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
         }
      }
      else
      {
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
      }
   }
   else
   {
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
   }
   Car.MC_Car.play();
}
function checkSamTimer()
{
   if(8 - numLevel < SamStopTimer.getCurrentTime())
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
