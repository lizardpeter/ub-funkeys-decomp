_global.CBigFlipperClass = function()
{
   this.init();
};
CBigFlipperClass.prototype = new MovieClip();
CBigFlipperClass.prototype.init = function(a_letter)
{
   var _loc1_ = this;
   _loc1_.strLetter = "";
   _loc1_.hColor = 16777215;
   _loc1_.enabled = true;
   _loc1_.tabIndex = -1;
   _loc1_.tabEnabled = false;
   _loc1_.clearLetter();
};
CBigFlipperClass.prototype.setLetter = function(a_letter)
{
   var _loc1_ = this;
   _loc1_.strLetter = a_letter.charAt(0);
   _loc1_.img.strLetter = _loc1_.strLetter;
};
CBigFlipperClass.prototype.getLetter = function()
{
   return this.strLetter;
};
CBigFlipperClass.prototype.showLetter = function(_showInterval)
{
   var _loc1_ = this;
   _loc1_.img.removeMovieClip();
   var _loc2_;
   if(_showInterval == undefined)
   {
      _loc1_.attachMovie(_loc1_.strLetter + "_letter","img",1);
      if(_loc1_.strLetter == "W")
      {
         _loc1_.img._width *= 0.9;
         _loc1_.img._x -= 2;
      }
      _loc2_ = _loc1_._width / 2;
      _loc1_.img._x += 39 - _loc2_;
   }
   else
   {
      var intervalId = _global.setTimeout(_loc1_.attachMovie(_loc1_.strLetter + "_letter","img",1),_showInterval * 1000);
   }
   _loc1_.img.strLetter = _loc1_.strLetter;
};
CBigFlipperClass.prototype.clearLetter = function()
{
   var _loc1_ = this;
   _loc1_.strLetter = "";
   _loc1_.img.removeMovieClip();
   _loc1_.attachMovie("flipper_animation","img",1);
   _loc1_.img._alpha = 1;
};
CBigFlipperClass.prototype.shuffle = function(a_time)
{
   var _loc1_ = this;
   _loc1_.img.removeMovieClip();
   _loc1_.attachMovie("flipper_random","img",1);
   _loc1_.img._alpha = 1;
   _loc1_.endShuffle = getTimer() + a_time;
   _loc1_.onEnterFrame = function()
   {
      var _loc1_ = this;
      if(getTimer() > _loc1_.endShuffle)
      {
         _loc1_.showLetter();
         _loc1_.onEnterFrame = null;
      }
   };
};
CBigFlipperClass.prototype.setLetterColor = function(a_color)
{
   var _loc2_ = this;
   _loc2_.hColor = a_color;
   var _loc1_;
   if(_loc2_.img.letter != undefined)
   {
      _loc1_ = new Color(_loc2_.img.letter);
      _loc1_.setRGB(a_color);
   }
};
Object.registerClass("CBigFlipper",CBigFlipperClass);
