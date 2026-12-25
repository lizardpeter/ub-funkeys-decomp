_global.CSmFlipperClass = function()
{
   this.init();
};
CSmFlipperClass.prototype = new MovieClip();
CSmFlipperClass.prototype.init = function(a_letter)
{
   var _loc1_ = this;
   _loc1_.tabIndex = -1;
   if(_loc1_.hColor == undefined)
   {
      _loc1_.hColor = 16777215;
   }
   if(_loc1_.strLetter == undefined || _loc1_.strLetter == "")
   {
      _loc1_.clearLetter();
      _loc1_.img.gotoAndStop("stop");
   }
   else
   {
      _loc1_.showLetter();
   }
};
CSmFlipperClass.prototype.setLetter = function(a_letter)
{
   var _loc1_ = this;
   _loc1_.strLetter = a_letter.charAt(0);
   _loc1_.img.strLetter = _loc1_.strLetter;
};
CSmFlipperClass.prototype.getLetter = function()
{
   return this.strLetter;
};
CSmFlipperClass.prototype.showLetter = function()
{
   var _loc1_ = this;
   _loc1_.img.removeMovieClip();
   _loc1_.attachMovie(_loc1_.strLetter + "_letter","img",1);
   _loc1_.img._xscale = _loc1_.img._yscale = 50;
   _loc1_.img.strLetter = _loc1_.strLetter;
};
CSmFlipperClass.prototype.clearLetter = function()
{
   var _loc1_ = this;
   _loc1_.strLetter = "";
   _loc1_.img.removeMovieClip();
   _loc1_.attachMovie("flipper_small_animation","img",1);
   _loc1_.img._alpha = 1;
};
CSmFlipperClass.prototype.shuffle = function(a_time)
{
   var _loc1_ = this;
   _loc1_.img.removeMovieClip();
   _loc1_.attachMovie("flipper_small_random","img",1);
   _loc1_.img._alpha = 1;
   _loc1_.endShuffle = getTimer() + a_time;
   var _loc2_ = _loc1_.getLetter().charCodeAt(0);
   if(_loc2_ >= 65 && _loc2_ <= 90)
   {
      _loc1_.onEnterFrame = function()
      {
         var _loc1_ = this;
         if(getTimer() > _loc1_.endShuffle)
         {
            _loc1_.showLetter();
            _loc1_.onEnterFrame = null;
         }
      };
   }
   else if(_loc2_ >= 48 && _loc2_ <= 57)
   {
      _loc1_.letterFrame = _loc2_ - 21;
      _loc1_.img.gotoAndPlay(27);
      _loc1_.onEnterFrame = function()
      {
         var _loc1_ = this;
         if(_loc1_.img._currentframe >= _loc1_.letterFrame)
         {
            _loc1_.showLetter();
            _loc1_.onEnterFrame = null;
         }
      };
   }
   else
   {
      _loc1_.showLetter();
   }
};
CSmFlipperClass.prototype.setLetterColor = function(a_color)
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
Object.registerClass("CSmFlipper",CSmFlipperClass);
