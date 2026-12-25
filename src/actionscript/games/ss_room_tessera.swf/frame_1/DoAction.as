function Preload(Void)
{
   if(getBytesLoaded() == getBytesTotal())
   {
      delete loading.onEnterFrame;
      loading.removeMovieClip();
      this.gotoAndStop("title");
   }
   var _loc2_ = Math.round(getBytesLoaded() * 100 / getBytesTotal());
   tfStatus.text = "LOADING " + _loc2_ + "%";
   mcLoadBar._xscale = _loc2_;
}
function chooseGameEndProcedure()
{
   if(tKey == undefined)
   {
      tKey = "sjri5jf85jdor560";
   }
   gameEndSubmitUrl = "http://freeplay.gamedek.com/gameend.aspx";
   if(params == undefined)
   {
      myVariables.load("config.txt");
   }
   else
   {
      decryptParams(params);
      crypto = 2;
   }
}
function g_fSetGameSize(a_numWidth, a_numHeight)
{
   g_numGameWidth = a_numWidth;
   g_numGameHeight = a_numHeight;
}
function t_fLoadGameEnd()
{
   mcResign.removeMovieClip();
   mcGameOver.removeMovieClip();
   if(mcGameEnd != undefined)
   {
      mcGameEnd.removeMovieClip();
   }
   endContainerHolder.createEmptyMovieClip("mcGameEnd", 100);
   endContainerHolder.createEmptyMovieClip("mcGameEndBack", 99);
   with(endContainerHolder.mcGameEndBack)
   {
      var backColor = 0;
      beginFill(backColor, 100);
      lineStyle(1, backColor, 100);
      moveTo(0, 0);
      lineTo(g_numGameWidth, 0);
      lineTo(g_numGameWidth, g_numGameHeight);
      lineTo(0, g_numGameHeight);
      lineTo(0, 0);
      endFill();
   }
   if(freeplayid != undefined)
   {
      downloadURL += affiliateId;
   }
   var endUrlArray = new Array();
   endUrlArray = endURL.split(".");
   var subString = endUrlArray[endUrlArray.length - 1];
   if(subString == "aspx" || subString == "html")
   {
      getURL(endURL, "_self");
   }
   else
   {
      endContainerHolder.mcGameEnd.loadMovie(endURL, mcGameEnd);
      endContainerHolder.playAgain = playAgain;
   }
}
function TEAEncrypt(src, key) /*: 16 15 14 */
{
   var _loc2_ = charsToLongs(strToChars(src));
   var _loc9_ = charsToLongs(strToChars(key));
   var _loc7_ = _loc2_.length;
   if(_loc7_ == 0)
   {
      return "";
   }
   if(_loc7_ == 1)
   {
      _loc2_[_loc7_++] = 0;
   }
   var _loc3_ = _loc2_[_loc7_ - 1];
   var _loc4_ = _loc2_[0];
   var _loc11_ = 2654435769.0;
   var _loc12_ = 4294967295.0;
   var _loc5_ = undefined;
   var _loc8_ = undefined;
   var _loc10_ = Math.floor(6 + 52 / _loc7_);
   var _loc6_ = 0;
   var _loc13_ = 0;
   while(_loc10_-- > 0)
   {
      _loc6_ += _loc11_;
      _loc6_ >>>= 0;
      _loc8_ = _loc6_ >>> 2 & 3;
      for(_loc1_ = 0; _loc1_ < _loc7_ - 1; _loc1_++)
      {
         _loc4_ = _loc2_[_loc1_ + 1];
         _loc5_ = (_loc3_ >>> 5 ^ _loc4_ << 2) + (_loc4_ >>> 3 ^ _loc3_ << 4) ^ (_loc6_ ^ _loc4_) + (_loc9_[_loc1_ & 3 ^ _loc8_] ^ _loc3_);
         _loc5_ >>>= 0;
         _loc2_[_loc1_] += _loc5_;
         _loc2_[_loc1_] >>>= 0;
         _loc3_ = _loc2_[_loc1_];
      }
      _loc4_ = _loc2_[0];
      _loc5_ = (_loc3_ >>> 5 ^ _loc4_ << 2) + (_loc4_ >>> 3 ^ _loc3_ << 4) ^ (_loc6_ ^ _loc4_) + (_loc9_[_loc1_ & 3 ^ _loc8_] ^ _loc3_);
      _loc5_ >>>= 0;
      _loc2_[_loc7_ - 1] += _loc5_;
      _loc2_[_loc7_ - 1] >>>= 0;
      _loc3_ = _loc2_[_loc7_ - 1];
   }
   return charsToHex(longsToChars(_loc2_));
}
function TEADecrypt(src, key) /*: 14 13 12 */
{
   var _loc4_ = charsToLongs(hexToChars(src));
   var _loc9_ = charsToLongs(strToChars(key));
   var _loc8_ = _loc4_.length;
   if(_loc8_ == 0)
   {
      return "";
   }
   var _loc2_ = _loc4_[_loc8_ - 1];
   var _loc3_ = _loc4_[0];
   var _loc10_ = 2654435769.0;
   var _loc6_ = undefined;
   var _loc7_ = undefined;
   var _loc11_ = Math.floor(6 + 52 / _loc8_);
   for(var _loc5_ = _loc11_ * _loc10_; _loc5_ != 0; _loc5_ -= _loc10_)
   {
      _loc7_ = _loc5_ >>> 2 & 3;
      for(_loc1_ = _loc8_ - 1; _loc1_ > 0; _loc1_--)
      {
         _loc2_ = _loc4_[_loc1_ - 1];
         _loc6_ = (_loc2_ >>> 5 ^ _loc3_ << 2) + (_loc3_ >>> 3 ^ _loc2_ << 4) ^ (_loc5_ ^ _loc3_) + (_loc9_[_loc1_ & 3 ^ _loc7_] ^ _loc2_);
         _loc3_ = _loc4_[_loc1_] -= _loc6_;
      }
      _loc2_ = _loc4_[_loc8_ - 1];
      _loc6_ = (_loc2_ >>> 5 ^ _loc3_ << 2) + (_loc3_ >>> 3 ^ _loc2_ << 4) ^ (_loc5_ ^ _loc3_) + (_loc9_[_loc1_ & 3 ^ _loc7_] ^ _loc2_);
      _loc3_ = _loc4_[0] -= _loc6_;
   }
   return charsToStr(longsToChars(_loc4_));
}
function charsToLongs(chars)
{
   var _loc3_ = new Array(Math.ceil(chars.length / 4));
   for(var _loc1_ = 0; _loc1_ < _loc3_.length; _loc1_++)
   {
      _loc3_[_loc1_] = chars[_loc1_ * 4] + (chars[_loc1_ * 4 + 1] << 8) + (chars[_loc1_ * 4 + 2] << 16) + (chars[_loc1_ * 4 + 3] << 24);
   }
   return _loc3_;
}
function longsToChars(longs)
{
   var _loc3_ = new Array();
   for(var _loc1_ = 0; _loc1_ < longs.length; _loc1_++)
   {
      _loc3_.push(longs[_loc1_] & 255, longs[_loc1_] >>> 8 & 255, longs[_loc1_] >>> 16 & 255, longs[_loc1_] >>> 24 & 255);
   }
   return _loc3_;
}
function charsToHex(chars)
{
   var _loc4_ = new String("");
   var _loc3_ = new Array("0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "a", "b", "c", "d", "e", "f");
   for(var _loc1_ = 0; _loc1_ < chars.length; _loc1_++)
   {
      _loc4_ += _loc3_[chars[_loc1_] >> 4] + _loc3_[chars[_loc1_] & 15];
   }
   return _loc4_;
}
function hexToChars(hex)
{
   var _loc3_ = new Array();
   for(var _loc1_ = hex.substr(0, 2) == "0x" ? 2 : 0; _loc1_ < hex.length; _loc1_ += 2)
   {
      _loc3_.push(parseInt(hex.substr(_loc1_, 2), 16));
   }
   return _loc3_;
}
function charsToStr(chars)
{
   var _loc3_ = new String("");
   for(var _loc1_ = 0; _loc1_ < chars.length; _loc1_++)
   {
      _loc3_ += String.fromCharCode(chars[_loc1_]);
   }
   return _loc3_;
}
function strToChars(str)
{
   var _loc3_ = new Array();
   for(var _loc1_ = 0; _loc1_ < str.length; _loc1_++)
   {
      _loc3_.push(str.charCodeAt(_loc1_));
   }
   return _loc3_;
}
function decryptParams(myParams)
{
   decPar = TEADecrypt(myParams, tKey);
   arrayOfVars = new Array();
   arrayOfVars = decPar.split("&");
   for(count = 0; count < arrayOfVars.length; count++)
   {
      varHolder = new Array();
      varHolder = arrayOfVars[count].split("=");
      set(varHolder[0], varHolder[1]);
      trc(varHolder[0]);
   }
}
stop();
this.createEmptyMovieClip("loading", 100);
loading.onEnterFrame = mx.utils.Delegate.create(this, Preload);
MovieClip.prototype.tabEnabled = false;
Button.prototype.tabEnabled = false;
this._focusrect = false;
Stage.showMenu = false;
_quality = "BEST";
_root.menu.hide();
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
var gameWidth = 635;
var gameHeight = 465;
myVariables = new LoadVars();
myVariables.onLoad = function(success)
{
   if(success)
   {
      crypto = 1;
      if(this.params == undefined)
      {
         endURL = this.endURL;
         scoreboardSubmitURL = this.scoreboardSubmitURL;
      }
      else
      {
         decryptParams(this.params);
         trace("arefgaw" + decryptParams);
      }
   }
   else
   {
      crypto = 0;
      trace("could not decrypt");
   }
};
xmlGameEnd = new XML();
xmlGameEnd.onLoad = function(success)
{
   if(success)
   {
      trace("DECRYPTIT:" + this.firstChild.firstChild.nodeValue);
      decryptParams(this.firstChild.firstChild.nodeValue);
      endURL = gameEndUrl;
      t_fLoadGameEnd();
      delete this.onLoad;
   }
   else
   {
   }
};
chooseGameEndProcedure();
g_fSetGameSize(gameWidth, gameHeight);
