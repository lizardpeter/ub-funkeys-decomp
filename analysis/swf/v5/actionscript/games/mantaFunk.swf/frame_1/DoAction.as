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
function t_fLoadGameEnd()
{
   mcResign.removeMovieClip();
   mcGameOver.removeMovieClip();
   if(mcGameEnd != undefined)
   {
      mcGameEnd.removeMovieClip();
   }
   endContainer.createEmptyMovieClip("mcGameEnd",100);
   endContainer.createEmptyMovieClip("mcGameEndBack",99);
   with(endContainer.mcGameEndBack)
   {
      var backColor = 0;
      beginFill(backColor,100);
      lineStyle(1,backColor,100);
      moveTo(0,0);
      lineTo(g_numGameWidth,0);
      lineTo(g_numGameWidth,g_numGameHeight);
      lineTo(0,g_numGameHeight);
      lineTo(0,0);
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
      getURL(endURL,"_self");
   }
   else
   {
      endContainer.mcGameEnd.loadMovie(endURL,mcGameEnd);
      endContainer.playAgain = playAgain;
   }
}
function postGameLog()
{
   var _loc1_;
   var _loc2_;
   if(gameLogEnabled == 1)
   {
      _loc1_ = new LoadVars();
      _loc2_ = TEAEncrypt("freeplayid=" + freeplayid + "&gameLog=" + gameLog,tKey);
      _loc1_.params = _loc2_;
      _loc1_.sendAndLoad(gameEndSubmitUrl,result_lv,"POST");
      gameLog = "";
   }
}
function addToLog(myAddition)
{
   if(gameLogEnabled == 1)
   {
      gameLog += myAddition;
   }
}
function trc(theString)
{
   trace(theString + ": " + eval(theString));
}
function TEAEncrypt(src, key)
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
   var _loc11_ = 2654435769;
   var _loc12_ = 4294967295;
   var _loc5_;
   var _loc8_;
   var _loc10_ = Math.floor(6 + 52 / _loc7_);
   var _loc6_ = 0;
   var _loc13_ = 0;
   var _loc1_;
   while(_loc10_-- > 0)
   {
      _loc6_ += _loc11_;
      _loc6_ >>>= 0;
      _loc8_ = _loc6_ >>> 2 & 3;
      _loc1_ = 0;
      while(_loc1_ < _loc7_ - 1)
      {
         _loc4_ = _loc2_[_loc1_ + 1];
         _loc5_ = (_loc3_ >>> 5 ^ _loc4_ << 2) + (_loc4_ >>> 3 ^ _loc3_ << 4) ^ (_loc6_ ^ _loc4_) + (_loc9_[_loc1_ & 3 ^ _loc8_] ^ _loc3_);
         _loc5_ >>>= 0;
         _loc2_[_loc1_] += _loc5_;
         _loc2_[_loc1_] >>>= 0;
         _loc3_ = _loc2_[_loc1_];
         _loc1_ = _loc1_ + 1;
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
function TEADecrypt(src, key)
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
   var _loc10_ = 2654435769;
   var _loc6_;
   var _loc7_;
   var _loc11_ = Math.floor(6 + 52 / _loc8_);
   var _loc5_ = _loc11_ * _loc10_;
   var _loc1_;
   var _loc0_;
   while(_loc5_ != 0)
   {
      _loc7_ = _loc5_ >>> 2 & 3;
      _loc1_ = _loc8_ - 1;
      while(_loc1_ > 0)
      {
         _loc2_ = _loc4_[_loc1_ - 1];
         _loc6_ = (_loc2_ >>> 5 ^ _loc3_ << 2) + (_loc3_ >>> 3 ^ _loc2_ << 4) ^ (_loc5_ ^ _loc3_) + (_loc9_[_loc1_ & 3 ^ _loc7_] ^ _loc2_);
         _loc3_ = _loc4_[_loc1_] -= _loc6_;
         _loc1_ = _loc1_ - 1;
      }
      _loc2_ = _loc4_[_loc8_ - 1];
      _loc6_ = (_loc2_ >>> 5 ^ _loc3_ << 2) + (_loc3_ >>> 3 ^ _loc2_ << 4) ^ (_loc5_ ^ _loc3_) + (_loc9_[_loc1_ & 3 ^ _loc7_] ^ _loc2_);
      _loc3_ = _loc4_[0] -= _loc6_;
      _loc5_ -= _loc10_;
   }
   return charsToStr(longsToChars(_loc4_));
}
function charsToLongs(chars)
{
   var _loc3_ = new Array(Math.ceil(chars.length / 4));
   var _loc1_ = 0;
   while(_loc1_ < _loc3_.length)
   {
      _loc3_[_loc1_] = chars[_loc1_ * 4] + (chars[_loc1_ * 4 + 1] << 8) + (chars[_loc1_ * 4 + 2] << 16) + (chars[_loc1_ * 4 + 3] << 24);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function longsToChars(longs)
{
   var _loc3_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < longs.length)
   {
      _loc3_.push(longs[_loc1_] & 0xFF,longs[_loc1_] >>> 8 & 0xFF,longs[_loc1_] >>> 16 & 0xFF,longs[_loc1_] >>> 24 & 0xFF);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function charsToHex(chars)
{
   var _loc4_ = new String("");
   var _loc3_ = new Array("0","1","2","3","4","5","6","7","8","9","a","b","c","d","e","f");
   var _loc1_ = 0;
   while(_loc1_ < chars.length)
   {
      _loc4_ += _loc3_[chars[_loc1_] >> 4] + _loc3_[chars[_loc1_] & 0x0F];
      _loc1_ = _loc1_ + 1;
   }
   return _loc4_;
}
function hexToChars(hex)
{
   var _loc3_ = new Array();
   var _loc1_ = hex.substr(0,2) != "0x" ? 0 : 2;
   while(_loc1_ < hex.length)
   {
      _loc3_.push(parseInt(hex.substr(_loc1_,2),16));
      _loc1_ += 2;
   }
   return _loc3_;
}
function charsToStr(chars)
{
   var _loc3_ = new String("");
   var _loc1_ = 0;
   while(_loc1_ < chars.length)
   {
      _loc3_ += String.fromCharCode(chars[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function strToChars(str)
{
   var _loc3_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < str.length)
   {
      _loc3_.push(str.charCodeAt(_loc1_));
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function decryptParams(myParams)
{
   decPar = TEADecrypt(myParams,tKey);
   arrayOfVars = new Array();
   arrayOfVars = decPar.split("&");
   count = 0;
   while(count < arrayOfVars.length)
   {
      varHolder = new Array();
      varHolder = arrayOfVars[count].split("=");
      set(varHolder[0],varHolder[1]);
      count++;
   }
}
function completed()
{
   trace("complete");
   play();
}
fscommand("showmenu","false");
stop();
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
var crypto = 0;
var gameLog = "";
myVariables = new LoadVars();
myVariables.onLoad = function(success)
{
   if(success)
   {
      crypto = 1;
      _root.decryptParams(this.params);
   }
   else
   {
      crypto = 0;
   }
};
_root.xmlGameEnd = new XML();
_root.xmlGameEnd.onLoad = function(success)
{
   if(success)
   {
      _root.decryptParams(this.firstChild.firstChild.nodeValue);
      _root.endURL = _root.gameEndUrl;
      _root.t_fLoadGameEnd();
      delete this.onLoad;
   }
};
var result_lv = new LoadVars();
result_lv.onLoad = function(success)
{
   if(success)
   {
      trace("whatAmI" + this);
   }
   else
   {
      trace("Error receiving from server.");
   }
};
chooseGameEndProcedure();
myProgressBarListener = new Object();
myProgressBarListener = function(eventObject)
{
};
housepop = false;
truckpop = false;
santapop = false;
allpop = false;
myProgressBar.addEventListener("completed",myProgressBarListener);
myProgressBar.mode = "polled";
myProgressBar.source = "this";
myProgressBar.conversion = "1";
myProgressBar.label = "LOADING %3%%";
myProgressBar.direction = "right";
myProgressBar.labelPlacement = "bottom";
myProgressBar.setStyle("themeColor",16711680);
myProgressBar.setStyle("trackColor",65280);
myProgressBar.setStyle("barColor",65280);
instructions = false;
stop();
