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
      endContainer.loadMovie(endURL);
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
}
function TEAEncrypt(src, key)
{
   var _loc2_ = charsToLongs(strToChars(src));
   var k = charsToLongs(strToChars(key));
   var n = _loc2_.length;
   if(n == 0)
   {
      return "";
   }
   if(n == 1)
   {
      _loc2_[n++] = 0;
   }
   var _loc3_ = _loc2_[n - 1];
   var y = _loc2_[0];
   var delta = 2654435769;
   var max32 = 4294967295;
   var mx;
   var e;
   var q = Math.floor(6 + 52 / n);
   var sum = 0;
   var sum2 = 0;
   var _loc1_;
   while(q-- > 0)
   {
      sum += delta;
      sum >>>= 0;
      e = sum >>> 2 & 3;
      _loc1_ = 0;
      while(_loc1_ < n - 1)
      {
         y = _loc2_[_loc1_ + 1];
         mx = (_loc3_ >>> 5 ^ y << 2) + (y >>> 3 ^ _loc3_ << 4) ^ (sum ^ y) + (k[_loc1_ & 3 ^ e] ^ _loc3_);
         mx >>>= 0;
         _loc2_[_loc1_] += mx;
         _loc2_[_loc1_] >>>= 0;
         _loc3_ = _loc2_[_loc1_];
         _loc1_ = _loc1_ + 1;
      }
      y = _loc2_[0];
      mx = (_loc3_ >>> 5 ^ y << 2) + (y >>> 3 ^ _loc3_ << 4) ^ (sum ^ y) + (k[_loc1_ & 3 ^ e] ^ _loc3_);
      mx >>>= 0;
      _loc2_[n - 1] += mx;
      _loc2_[n - 1] >>>= 0;
      _loc3_ = _loc2_[n - 1];
   }
   return charsToHex(longsToChars(_loc2_));
}
function TEADecrypt(src, key)
{
   var v = charsToLongs(hexToChars(src));
   var k = charsToLongs(strToChars(key));
   var n = v.length;
   if(n == 0)
   {
      return "";
   }
   var _loc2_ = v[n - 1];
   var _loc3_ = v[0];
   var delta = 2654435769;
   var mx;
   var e;
   var q = Math.floor(6 + 52 / n);
   var sum = q * delta;
   var _loc1_;
   var _loc0_;
   while(sum != 0)
   {
      e = sum >>> 2 & 3;
      _loc1_ = n - 1;
      while(_loc1_ > 0)
      {
         _loc2_ = v[_loc1_ - 1];
         mx = (_loc2_ >>> 5 ^ _loc3_ << 2) + (_loc3_ >>> 3 ^ _loc2_ << 4) ^ (sum ^ _loc3_) + (k[_loc1_ & 3 ^ e] ^ _loc2_);
         _loc3_ = v[_loc1_] -= mx;
         _loc1_ = _loc1_ - 1;
      }
      _loc2_ = v[n - 1];
      mx = (_loc2_ >>> 5 ^ _loc3_ << 2) + (_loc3_ >>> 3 ^ _loc2_ << 4) ^ (sum ^ _loc3_) + (k[_loc1_ & 3 ^ e] ^ _loc2_);
      _loc3_ = v[0] -= mx;
      sum -= delta;
   }
   return charsToStr(longsToChars(v));
}
function charsToLongs(chars)
{
   var _loc2_ = chars;
   var _loc3_ = new Array(Math.ceil(_loc2_.length / 4));
   var _loc1_ = 0;
   while(_loc1_ < _loc3_.length)
   {
      _loc3_[_loc1_] = _loc2_[_loc1_ * 4] + (_loc2_[_loc1_ * 4 + 1] << 8) + (_loc2_[_loc1_ * 4 + 2] << 16) + (_loc2_[_loc1_ * 4 + 3] << 24);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function longsToChars(longs)
{
   var _loc2_ = longs;
   var _loc3_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_.push(_loc2_[_loc1_] & 0xFF,_loc2_[_loc1_] >>> 8 & 0xFF,_loc2_[_loc1_] >>> 16 & 0xFF,_loc2_[_loc1_] >>> 24 & 0xFF);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function charsToHex(chars)
{
   var _loc2_ = chars;
   var result = new String("");
   var _loc3_ = new Array("0","1","2","3","4","5","6","7","8","9","a","b","c","d","e","f");
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      result += _loc3_[_loc2_[_loc1_] >> 4] + _loc3_[_loc2_[_loc1_] & 0x0F];
      _loc1_ = _loc1_ + 1;
   }
   return result;
}
function hexToChars(hex)
{
   var _loc2_ = hex;
   var _loc3_ = new Array();
   var _loc1_ = _loc2_.substr(0,2) != "0x" ? 0 : 2;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_.push(parseInt(_loc2_.substr(_loc1_,2),16));
      _loc1_ += 2;
   }
   return _loc3_;
}
function charsToStr(chars)
{
   var _loc2_ = chars;
   var _loc3_ = new String("");
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_ += String.fromCharCode(_loc2_[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function strToChars(str)
{
   var _loc2_ = str;
   var _loc3_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_.push(_loc2_.charCodeAt(_loc1_));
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
function createSound(soundName)
{
   sndCont.createEmptyMovieClip(soundName,numSounds);
   set(soundName,new Sound(eval("sndCont." + soundName)));
   eval(soundName).attachSound(soundName);
   numSounds++;
}
_quality = "BEST";
_global.myVolleyBall.menu.hide();
fscommand("showmenu","false");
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
   var _loc1_ = _root;
   if(success)
   {
      _loc1_.decryptParams(this.firstChild.firstChild.nodeValue);
      _loc1_.endURL = _loc1_.gameEndUrl;
      _loc1_.t_fLoadGameEnd();
      delete this.onLoad;
   }
};
var result_lv = new LoadVars();
result_lv.onLoad = function(success)
{
   if(!success)
   {
   }
};
stop();
numSounds = 5;
globalSound = new Sound();
createSound("whistle");
whistle.setVolume(60);
createSound("hitSound");
createSound("ball_hits_wall");
createSound("head_ball");
createSound("jump");
createSound("ball_hits_ground");
createSound("point_made");
hitWallSound.setVolume(50);
createSound("ball_hits_net");
hitsNetSound.setVolume(10);
oohSound.setVolume(60);
endGameWhistle.setVolume(60);
