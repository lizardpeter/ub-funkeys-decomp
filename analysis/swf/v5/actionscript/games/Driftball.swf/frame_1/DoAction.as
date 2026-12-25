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
   endContainer.createEmptyMovieClip("mcGameEnd",100);
   if(freeplayid != undefined)
   {
      downloadURL += affiliateId;
   }
   var _loc1_ = new Array();
   _loc1_ = endURL.split(".");
   var _loc2_ = _loc1_[_loc1_.length - 1];
   if(_loc2_ == "aspx" || _loc2_ == "html")
   {
      getURL(endURL,"_self");
   }
   else
   {
      endContainer.mcGameEnd.loadMovie(endURL,mcGameEnd);
      endContainer.playAgain = playAgain;
   }
}
function displayMsg(myMsg, myTime, myFunction, myBtn1, myBtnFunction1, myBtn2, myBtnFunction2)
{
   if(_root.msgTextStartHeight == undefined)
   {
      _root.msgTextStartHeight = stdDisplayMsg.myTextField.myTextField._y;
   }
   stdDisplayMsg.noBtn._visible = false;
   stdDisplayMsg.yesBtn._visible = false;
   stdDisplayMsg.okBtn._visible = false;
   stdDisplayMsg.myMsg = myMsg;
   stdDisplayMsg.myTime = myTime;
   stdDisplayMsg.myFunction = myFunction;
   if(myTime == 0)
   {
      if(myBtn1 != undefined)
      {
         eval("stdDisplayMsg." + myBtn1)._visible = true;
         eval("stdDisplayMsg." + myBtn1).onRelease = function()
         {
            stdDisplayMsg.gotoAndStop("removeMeFrame");
            myBtnFunction1();
         };
      }
      if(myBtn2 != undefined)
      {
         eval("stdDisplayMsg." + myBtn2)._visible = true;
         eval("stdDisplayMsg." + myBtn2).onRelease = function()
         {
            stdDisplayMsg.gotoAndStop("removeMeFrame");
            myBtnFunction2();
         };
      }
      stdDisplayMsg.gotoAndStop(2);
   }
   else
   {
      stdDisplayMsg.gotoAndPlay(2);
   }
}
function createHelp(helpName, helpMsg)
{
   helpMessageNames.push(helpName);
   set("blnShowed" + helpName + "HM",false);
   set(helpName + "Msg",helpMsg);
}
function showHelp(helpName)
{
   msgToPresent.push(helpName);
}
function presentHelp()
{
   if(blnGameOn && msgToPresent.length > 0)
   {
      helpName = msgToPresent.pop();
      if(!eval("blnShowed" + helpName + "HM"))
      {
         set("blnShowed" + helpName + "HM",true);
         helpMessage.helpTextField.text = eval(helpName + "Msg");
         helpMessage.helpImage.holder.removeMovieClip();
         helpMessage.helpImage.createEmptyMovieClip("holder",1);
         helpMessage.helpImage.holder.attachMovie(helpName,"img",1);
         blnGameOn = false;
         helpMessage.gotoAndPlay(2);
      }
   }
}
function createKeyboardCommand(keyFunctionName, keyFunctionMsg, defaultAsciValue, smooth)
{
   set(keyFunctionName + "Obj",new KeyboardCommand(keyFunctionName,keyFunctionMsg,defaultAsciValue));
   if(!smooth)
   {
      keyboardCommands.push(eval(keyFunctionName + "Obj"));
   }
   else
   {
      smoothKeyboardCommands.push(eval(keyFunctionName + "Obj"));
   }
}
function smoothKeyMovement()
{
   countKeyss = 0;
   while(countKeyss < smoothKeyboardCommands.length)
   {
      if(Key.isDown(smoothKeyboardCommands[countKeyss].myAsciKey))
      {
         if(blnWaitForKey)
         {
            pressKey(smoothKeyboardCommands[countKeyss].myAsciKey);
         }
         else
         {
            commandToDo = eval(smoothKeyboardCommands[countKeyss].myName + "Function");
            commandToDo();
         }
      }
      countKeyss++;
   }
}
function pressKey(theKey)
{
   countKeys = 0;
   while(countKeys < keyboardCommands.length)
   {
      if(keyboardCommands[countKeys].myAsciKey == theKey)
      {
         commandToDo = eval(keyboardCommands[countKeys].myName + "Function");
         commandToDo();
      }
      countKeys++;
   }
}
function generateChangeKeyControls(boardName)
{
   countKeys = 0;
   while(countKeys < keyboardCommands.length)
   {
      eval(boardName).attachMovie("keyCommandChanger",keyboardCommands[countKeys].myName + "Changer",countKeys);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer._x",eval(boardName + ".KCBackground")._x);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer._y",eval(boardName + ".KCBackground")._y + eval(boardName + "." + keyboardCommands[countKeys].myName + "Changer")._height * countKeys);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer.myMsg",keyboardCommands[countKeys].myMsg);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer.myAsciKey",keyboardCommands[countKeys].myAsciKey);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer.myName",keyboardCommands[countKeys].myName);
      countKeys++;
   }
   countKeyss = 0;
   while(countKeyss < smoothKeyboardCommands.length)
   {
      eval(boardName).attachMovie("keyCommandChanger",smoothKeyboardCommands[countKeyss].myName + "Changer",countKeys + countKeyss);
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer._x",eval(boardName + ".KCBackground")._x);
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer._y",eval(boardName + ".KCBackground")._y + eval(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer")._height * (countKeys + countKeyss));
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer.myMsg",smoothKeyboardCommands[countKeyss].myMsg);
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer.myAsciKey",smoothKeyboardCommands[countKeyss].myAsciKey);
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer.myName",smoothKeyboardCommands[countKeyss].myName);
      countKeyss++;
   }
   set(boardName + ".KCBackground._width",eval(boardName + "." + keyboardCommands[0].myName + "Changer")._width);
   set(boardName + ".KCBackground._height",eval(boardName + "." + keyboardCommands[0].myName + "Changer")._height * (keyboardCommands.length + smoothKeyboardCommands.length));
}
function saveAndLoad()
{
   if(userVars.data.soundOnBln == undefined)
   {
      createNewUser();
   }
   else
   {
      loadUserData();
   }
}
function createSound(soundName, myVol, isMusic, soundId)
{
   if(isMusic)
   {
      sndController.musicController.createEmptyMovieClip(soundName,numSounds + 1);
      set(soundName,new Sound(eval("sndController.musicController." + soundName)));
   }
   else
   {
      sndController.soundController.createEmptyMovieClip(soundName,numSounds + 1);
      set(soundName,new Sound(eval("sndController.soundController." + soundName)));
   }
   if(soundId != undefined)
   {
      eval(soundName).attachSound(soundId);
   }
   else
   {
      eval(soundName).attachSound(soundName);
   }
   eval(soundName).setVolume(myVol);
   soundsArray[numSounds] = eval(soundName);
   numSounds++;
}
function g_fSetSoundOn()
{
   soundOnBln = true;
   saveUserData();
   globalSound.setVolume(100);
   sndClick.start();
}
function g_fSetSoundOff()
{
   soundOnBln = false;
   saveUserData();
   globalSound.setVolume(0);
}
function g_fSetMusicOn()
{
   musicOnBln = true;
   saveUserData();
   globalMusic.setVolume(100);
   sndClick.start();
}
function g_fSetMusicOff()
{
   musicOnBln = false;
   saveUserData();
   globalMusic.setVolume(0);
}
function playSound(obj, offset, times, vol)
{
   if(vol != undefined)
   {
      obj.setVolume(vol);
   }
   obj.start(offset,times);
}
function runTimer()
{
   if(_root.blnGameOn)
   {
      if(timer > timeWarningAt && timer - 1 / _root.frameRate < timeWarningAt)
      {
         clockSound.start();
      }
      _root.timer -= 1 / _root.frameRate;
      gameField._y += speedLow;
   }
   var _loc2_;
   if(_root.timer >= 0)
   {
      _root.clock.text = Math.floor(_root.timer / 60);
      _root.clock.text += ":";
      _loc2_ = String(Math.floor(_root.timer % 60));
      if(_loc2_.length == 1)
      {
         _loc2_ = "0" + _loc2_;
      }
      _root.clock.text += _loc2_;
   }
   else if(_root.blnGameOn)
   {
      gameOver();
   }
}
function trc(theString)
{
   trace(theString + ": " + eval(theString));
}
function g_fGetRandomValue(a_numMaxValue)
{
   g_numRandomSeed = g_numRandomSeed * g_A % 2147352576;
   var _loc1_ = Math.floor(g_numRandomSeed * a_numMaxValue / g_C) % a_numMaxValue;
   return _loc1_;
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
      trc(varHolder[0]);
      count++;
   }
}
function createNewUser()
{
   userVars.data.points = highestPoints;
   userVars.data.musicOnBln = musicOnBln;
   userVars.data.soundOnBln = soundOnBln;
   userVars.data.userVars.flush();
   saveAndLoad();
}
function saveUserData()
{
   userVars.data.points = highestPoints;
   userVars.data.musicOnBln = musicOnBln;
   userVars.data.soundOnBln = soundOnBln;
   userVars.data.userVars.flush();
}
function loadUserData()
{
   highestPoints = Number(userVars.data.points);
   musicOnBln = Boolean(userVars.data.musicOnBln);
   soundOnBln = Boolean(userVars.data.soundOnBln);
}
_quality = "BEST";
_root.menu.hide();
fscommand("showmenu","false");
this._visible = false;
var gameHeight = Stage.height;
var gameWidth = Stage.width;
_root.menu.hide();
_root.tabEnabled = false;
_root.tabChildren = false;
MovieClip.prototype.tabEnabled = false;
Button.prototype.tabEnabled = false;
TextField.prototype.tabEnabled = false;
fscommand("showmenu","false");
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
var startX = 0;
var startY = 0;
var gameWidth = 680;
var gameHeight = 540;
var frameRate = 30;
var timer = 0;
var timeWarningAt = 0;
var crypto = 0;
var blnStartGame = false;
var blnGameOver = false;
var blnGameOn = false;
var userVars = SharedObject.getLocal("Template_user_vars");
myVariables = new LoadVars();
myVariables.onLoad = function(success)
{
   if(success)
   {
      trace(this.params);
      crypto = 1;
      _root.decryptParams(this.params);
   }
   else
   {
      crypto = 0;
      trace("could not decrypt");
   }
};
puzzle_XML = new XML();
puzzle_XML.ignoreWhite = true;
puzzle_XML.onLoad = function(success)
{
   if(success)
   {
      loadPuzzleValues();
      gotoAndStop("playGameFrame");
      play();
   }
};
_root.xmlGameEnd = new XML();
_root.xmlGameEnd.onLoad = function(success)
{
   if(success)
   {
      trace("DECRYPTIT:" + this.firstChild.firstChild.nodeValue);
      _root.decryptParams(this.firstChild.firstChild.nodeValue);
      _root.endURL = _root.gameEndUrl;
      _root.t_fLoadGameEnd();
      delete this.onLoad;
   }
};
playAgain = function()
{
   gotoAndStop("introFrame");
   play();
};
var helpMessageNames = new Array();
var msgToPresent = new Array();
var blnWaitForKey = false;
var keyboardCommands = new Array();
var smoothKeyboardCommands = new Array();
var waitingCommandName = "";
var numSounds = 0;
var soundOnBln = true;
var musicOnBln = true;
var g_sndGlobalSound = new Sound();
var soundsArray = new Array();
sndController.musicController.removeMovieClip();
sndController.createEmptyMovieClip("musicController",5);
var globalMusic = new Sound(sndController.musicController);
sndController.soundController.removeMovieClip();
sndController.createEmptyMovieClip("soundController",10);
var globalSound = new Sound(sndController.soundController);
createSound("clockSound");
var g_A = 3423313;
var g_C = 2435;
if(g_numRandomSeed == undefined)
{
   g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
}
MovieClip.prototype.wait = function(interval)
{
   this.stop();
   this.interval = interval * 1000;
   this.startTime = getTimer();
   this.onEnterFrame = function()
   {
      if(getTimer() - this.startTime > this.interval)
      {
         delete this.onEnterFrame;
         this.play();
      }
   };
};
MovieClip.prototype.zoom = function(mc, end, time)
{
   var _loc2_ = mc._xscale;
   var _loc3_ = mc._yscale;
   tweenXscale = new mx.transitions.Tween(mc,"_xscale",mx.transitions.easing.Strong.easeOut,_loc2_,end,time);
   tweenYscale = new mx.transitions.Tween(mc,"_yscale",mx.transitions.easing.Strong.easeOut,_loc3_,end,time);
};
MovieClip.prototype.slideIn = function(mc, beginX, time)
{
   var _loc1_ = mc._x;
   tweenX = new mx.transitions.Tween(mc,"_x",mx.transitions.easing.Strong.easeOut,beginX,_loc1_,time);
};
MovieClip.prototype.slideUp = function(mc, beginY, time)
{
   var _loc1_ = mc._y;
   tweenY = new mx.transitions.Tween(mc,"_y",mx.transitions.easing.Strong.easeOut,beginY,_loc1_,time);
};
MovieClip.prototype.pop = function(mc, begin, end, time)
{
   tweenXscale = new mx.transitions.Tween(mc,"_xscale",mx.transitions.easing.Back.easeOut,begin,end,time);
   tweenYscale = new mx.transitions.Tween(mc,"_yscale",mx.transitions.easing.Back.easeOut,begin,end,time);
};
MovieClip.prototype.fade = function(mc, begin, end, time)
{
   tweenFade = new mx.transitions.Tween(mc,"_alpha",mx.transitions.easing.None.easeNone,begin,end,time);
};
var blnPause = false;
var globalSound = new Sound(this);
var frameRate = 30;
var gameStarted = false;
var ballCnt = 0;
var blnGameOn = false;
var gameIntervalID = null;
var mainCalls = null;
var ballDepth = 1000;
var arrComponents = new Array();
var arrComponentTypes = new Array();
var arrBalls = new Array();
var arrBallEmitters = new Array();
var arrPlungers = new Array();
var arrObstacles = new Array();
var arrSaucers = new Array();
var arrSpinners = new Array();
var arrHoles = new Array();
var arrRollOvers = new Array();
var arrFlippers = new Array();
var PI = 3.141592653589793;
var score = 0;
var keyUpListener = new Object();
var keyDownListener = new Object();
Key.addListener(keyUpListener);
Key.addListener(keyDownListener);
var arrFrontDepObjs = new Array();
var arrBackDepObjs = new Array();
var arrYDepObjs = new Array();
var frontObjDepth = 3000;
var yObjDepth = 2000;
var backObjDepth = 1000;
var mcHighestDepth = 5000;
var paramXML = new XML();
paramXML.ignoreWhite = true;
var XMLexists = false;
var arrParams = new Array();
var nudgeTurns = 3;
var nudgeTurnsA = 0;
var blnLeftNudge = false;
var blnNudgeStart = false;
