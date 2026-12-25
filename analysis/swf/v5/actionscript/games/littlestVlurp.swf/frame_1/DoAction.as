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
function createHelp(helpName, helpMsg)
{
   helpMessageNames.push(helpName);
   set("blnShowed" + helpName + "HM",false);
   set(helpName + "Msg",helpMsg);
}
function showHelp(helpName)
{
   trace("helpName" + helpName);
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
   if(blnWaitForKey)
   {
      var isItOk = true;
      countKeys = 0;
      while(countKeys < keyboardCommands.length)
      {
         if(theKey == keyboardCommands[countKeys].myAsciKey)
         {
            isItOk = false;
            break;
         }
         if(theKey == smoothKeyboardCommands[countKeys].myAsciKey)
         {
            isItOk = false;
            break;
         }
         countKeys++;
      }
      if(isItOk)
      {
         blnWaitForKey = false;
         set(waitingCommandName + "Obj.myAsciKey",theKey);
         set("KCScreen." + waitingCommandName + "Changer.myAsciKey",theKey);
         eval("KCScreen." + waitingCommandName + "Changer").gotoAndPlay(1);
         KCScreen.hitChosenKey._x = -500;
      }
   }
   else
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
   if(userVars.data.points == undefined)
   {
      clearUserData();
      createNewUser();
   }
   else
   {
      loadUserData();
   }
}
function createSound(soundName, myVol, isMusic)
{
   sndController.createEmptyMovieClip(soundName,numSounds + 1);
   set(soundName,new Sound(eval("sndController." + soundName)));
   eval(soundName).attachSound(soundName);
   eval(soundName).setVolume(myVol);
   eval(soundName).myVol = myVol;
   eval(soundName).isMusic = isMusic;
   soundsArray[numSounds] = eval(soundName);
   trace(soundsArray[numSounds].myVol);
   numSounds++;
}
function g_fSetSoundOn()
{
   countS = 1;
   while(countS < numSounds)
   {
      if(!soundsArray[countS].isMusic)
      {
         soundsArray[countS].setVolume(soundsArray[countS].myVol);
      }
      countS++;
   }
   sndClick.start();
}
function g_fSetSoundOff()
{
   countS = 1;
   while(countS < numSounds)
   {
      if(!soundsArray[countS].isMusic)
      {
         soundsArray[countS].setVolume(0);
      }
      countS++;
   }
}
function g_fSetMusicOn()
{
   countS = 1;
   while(countS < numSounds)
   {
      if(soundsArray[countS].isMusic)
      {
         soundsArray[countS].setVolume(soundsArray[countS].myVol);
      }
      countS++;
   }
   sndClick.start();
}
function g_fSetMusicOff()
{
   countS = 1;
   while(countS < numSounds)
   {
      if(soundsArray[countS].isMusic)
      {
         soundsArray[countS].setVolume(0);
      }
      countS++;
   }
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
function displayMsg(myMsg, myTime, myFunction)
{
   if(_root.msgTextStartHeight == undefined)
   {
      _root.msgTextStartHeight = stdDisplayMsg.myTextField.myTextField._y;
   }
   stdDisplayMsg.myMsg = myMsg;
   stdDisplayMsg.myTime = myTime;
   stdDisplayMsg.myFunction = myFunction;
   stdDisplayMsg.gotoAndPlay(2);
   _root.btnActionHolder = _root.okButtonAction;
   _root.okButtonAction = _root.closeDisplayMsg;
}
function closeDisplayMsg()
{
   trace("inclse");
   _root.stdDisplayMsg.gotoAndPlay(5);
   _root.okButtonAction = null;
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
_quality = "BEST";
fscommand("showmenu","false");
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
stop();
var whatPlace = 1;
var firstPurgLevel = 20;
var firstHeavenLevel = 35;
var youWinRound = 20;
var locName = new Array("","Hell","Purg","Heaven");
var locPerspectiveDepthShrink = new Array(0,1,1,1);
var numExtraLives = 0;
var numExtraLivesArray = new Array(500,20000,50000,100000,150000,220000,3000000);
var greenSquaresHereHell1Name = "paint";
var greenSquaresHereHell2Name = "nail files";
var greenSquaresHerePurg1Name = "string";
var greenSquaresHerePurg2Name = "wood";
var greenSquaresHereHeaven1Name = "glue";
var greenSquaresHereHeavenName = "feathers";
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
var userVars = SharedObject.getLocal("Platformer_user_vars");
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
var g_sndGlobalSound = new Sound();
var soundsArray = new Array();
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
chooseGameEndProcedure();
startX = 0;
startY = 0;
gameWidth = 600;
gameHeight = 520;
frameRate = 30;
msgX = 0;
msgY = 0;
g_fSetGameSize(gameWidth,gameHeight);
userVars = SharedObject.getLocal("TLD_user_vars");
strRules = "Guide Vlurp to the door before the sun comes up to get to the next level.";
timeWarningAt = 5;
blnStartGame = false;
blnGameOver = false;
blnGameOn = false;
globalSound = new Sound(this);
globalSound.attachSound();
level = 1;
points = 0;
highestPoints = 0;
highestLevel = 0;
lives = 2;
timer = 450;
var numColumns = 0;
var numRows = 0;
var platformHeight = 30;
var platformWidth = 72;
var platformSpaceBetween = 2;
var platformDepth = 10;
var startingPlatformScale = 75;
var walkerDepth = 20000;
var GFX = 0;
var GFY = 0;
var walkerSpeed = 0.01 * frameRate;
var moveToX = 0;
var moveToY = 0;
var blnHideTiles = false;
var boxPoints = 0;
var levelArray = new Array();
var numPlays = 0;
var numWins = 0;
var xStepSpeed = walkerSpeed;
var yStepSpeed = walkerSpeed;
var blnWalkerMoving = false;
var walkOver = 0;
var stablePercent = 0;
var saveLevelsArray = new Array();
var numCoinsLeft = 0;
keyboardCommands = new Array();
createKeyboardCommand("moveUp","This makes the walker move up",38);
moveUpFunction = function()
{
   if(!blnWalkerMoving && blnGameOn)
   {
      doButtonPressed(gameField.walker.X,gameField.walker.Y - 1);
   }
   trace("up");
};
createKeyboardCommand("moveRight","This makes the walker move right",39);
moveRightFunction = function()
{
   if(!blnWalkerMoving && blnGameOn)
   {
      doButtonPressed(gameField.walker.X + 1,gameField.walker.Y);
   }
   trace("right");
};
createKeyboardCommand("moveDown","This makes the walker move down",40);
moveDownFunction = function()
{
   if(!blnWalkerMoving && blnGameOn)
   {
      doButtonPressed(gameField.walker.X,gameField.walker.Y + 1);
   }
   trace("down");
};
createKeyboardCommand("moveLeft","This makes the walker move left",37);
moveLeftFunction = function()
{
   if(!blnWalkerMoving && blnGameOn)
   {
      doButtonPressed(gameField.walker.X - 1,gameField.walker.Y);
   }
   trace("left");
};
createKeyboardCommand("pause","This will pause the game",80);
pauseFunction = function()
{
   if(!blnWalkerMoving && blnGameOn)
   {
      pauseMessage.gotoAndStop(2);
   }
};
createKeyboardCommand("ok","This is the \'OK\' button it\'s helpful",13);
okFunction = function()
{
   okButtonAction();
};
generateChangeKeyControls("KCScreen");
createHelp("walkerHelpHell","Here you are.  You can move around with the arrow keys to get to the stairs.");
createHelp("walkerHelpPurg","Now you are all white but you feel weird without your horns.");
createHelp("walkerHelpHeaven","It seems like you are almost an angel with these wing structures.");
createHelp("stableTileHell","This is a solid rock, it will not melt away when you step on it");
createHelp("stableTilePurg","This is a fresh log, it will not break  when you step on it");
createHelp("stableTileHeaven","This is a thick cloud, it will not disapear when you step on it");
createHelp("singleStepTileHell","This is a melting rock, it will melt away if you step on it.");
createHelp("singleStepTilePurg","This log is very rotten, it will crack and break when you step on it.");
createHelp("singleStepTileHeaven","This a very thin cloud, it disapear when you step on it.");
createHelp("doubleStepTileHell","This rock is just starting to melt, you can step on it twice before it melts away");
createHelp("doubleStepTilePurg","This log is just starting to rot, you can step on it twice before it breaks");
createHelp("doubleStepTileHeaven","This is a thin cloud, you can step on it twice before it disapears");
createHelp("greenSquaresHereHell1","Collect all of the watering cans to complete the level.");
createHelp("greenSquaresHerePurg1","This is a ball of string.  You will need this");
createHelp("greenSquaresHereHeaven1","This is some glue, you\'ll need this");
createHelp("greenSquaresHereHell2","Collect all the tomato pots to complete the level.");
createHelp("greenSquaresHerePurg2","You need to collect these wood peices.");
createHelp("greenSquaresHereHeaven2","You must pick up all the feathers.");
createHelp("finishHelp","You\'re trying to get to the stairway up before the time runs out!");
createHelp("teleportSquares","If you step on the square with the birch tree you will fly to the other one.");
createHelp("springBoardSquares","These squares will launch you an extra space in the direction you\'re going. Don\'t fall!");
createHelp("timerBonus","This is a timer bonus.  It will give you more time to get to the door");
createHelp("TitheHelp","Hey, getting into heaven ain\'t cheap to get to the next level you\'ll need to collect enough coins");
var bonusChance = 20;
speedBonusCountdown = 0;
lightStepCountdown = 0;
okButtonAction = function()
{
};
lookAtMe = new FocusManager();
