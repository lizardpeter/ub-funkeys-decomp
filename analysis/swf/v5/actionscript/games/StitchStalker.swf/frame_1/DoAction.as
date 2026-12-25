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
}
function createHelp(helpName, helpMsg)
{
   var _loc1_ = helpName;
   helpMessageNames.push(_loc1_);
   set("blnShowed" + _loc1_ + "HM",false);
   set(_loc1_ + "Msg",helpMsg);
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
      createNewUser();
   }
   else
   {
      loadUserData();
   }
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
   var _loc1_ = _root;
   if(_loc1_.blnGameOn)
   {
      if(timer > timeWarningAt && timer - 1 / _loc1_.frameRate < timeWarningAt)
      {
         clockSound.start();
      }
      _loc1_.timer -= 1 / _loc1_.frameRate;
      gameField._y += speedLow;
   }
   var _loc2_;
   if(_loc1_.timer >= 0)
   {
      _loc1_.clock.text = Math.floor(_loc1_.timer / 60);
      _loc1_.clock.text += ":";
      _loc2_ = String(Math.floor(_loc1_.timer % 60));
      if(_loc2_.length == 1)
      {
         _loc2_ = "0" + _loc2_;
      }
      _loc1_.clock.text += _loc2_;
   }
   else if(_loc1_.blnGameOn)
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
      trc(varHolder[0]);
      count++;
   }
}
function createSound(soundName)
{
   sndController.createEmptyMovieClip(soundName,numSounds);
   set(soundName,new Sound(eval("sndController." + soundName)));
   eval(soundName).attachSound(soundName);
   numSounds++;
}
_global.chaseGame = this;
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
   var _loc1_ = _root;
   var _loc2_ = this;
   if(success)
   {
      trace("DECRYPTIT:" + _loc2_.firstChild.firstChild.nodeValue);
      _loc1_.decryptParams(_loc2_.firstChild.firstChild.nodeValue);
      _loc1_.endURL = _loc1_.gameEndUrl;
      _loc1_.t_fLoadGameEnd();
      delete _loc2_.onLoad;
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
   var _loc1_ = this;
   _loc1_.stop();
   _loc1_.interval = interval * 1000;
   _loc1_.startTime = getTimer();
   _loc1_.onEnterFrame = function()
   {
      var _loc1_ = this;
      if(getTimer() - _loc1_.startTime > _loc1_.interval)
      {
         delete _loc1_.onEnterFrame;
         _loc1_.play();
      }
   };
};
MovieClip.prototype.zoom = function(mc, end, time)
{
   var _loc1_ = mc;
   var _loc3_ = _loc1_._xscale;
   var _loc2_ = _loc1_._yscale;
   tweenXscale = new mx.transitions.Tween(_loc1_,"_xscale",mx.transitions.easing.Strong.easeOut,_loc3_,end,time);
   tweenYscale = new mx.transitions.Tween(_loc1_,"_yscale",mx.transitions.easing.Strong.easeOut,_loc2_,end,time);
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
_parent.gameStart();
var numSounds = 1;
var g_sndGlobalSound = new Sound(sndController);
text1 = _parent.getMessage("mg_ss1");
text1 = text1 != null ? text1 : "Legendary for their ability to find and keep secrets, the Stitch have not earned this reputation by being lazy. Playing Stitch Stalker is how the Stitch constantly practice their sleuthing skills! How are your skills? You must follow the Very Rare Stitch to find out what secret he is hiding. However, you must not let him know you are following him or else he will lead you off the trail and his secret could be lost!  Look out for the Ghost Stitch! He is following the saying, taking a secret to the grave quite literally.";
text2 = _parent.getMessage("mg_ss2");
text2 = text2 != null ? text2 : "Nice Sleuthing, the Very Rare Stitch has led you to a bakery! The Stitch has picked up a mysterious box and is leaving. You must follow him to see what he is going to do with That package.";
text3 = _parent.getMessage("mg_ss3");
text3 = text3 != null ? text3 : "Interesting! It looks like the box contains a Funkberry Flavored Cake and he is showing it to a group of fellow Stitch. They must be up to something! You must follow them and discover what it is that they are up to.";
text4 = _parent.getMessage("mg_ss4");
text4 = text4 != null ? text4 : "Well done this is a big break through! It appears that the Stitch are planning a surprise birthday party for Mayor Sayso! You should follow them to find out where they are planning on throwing the party!";
text5 = _parent.getMessage("mg_ss5");
text5 = text5 != null ? text5 : "You have worked it all out! You know where they are meeting and know their party plans (you even know the flavor of the cake!).  But you have been spotted and must get away! What good is a secret if you can not keep it safe?";
text6 = _parent.getMessage("mg_ss6");
text6 = text6 != null ? text6 : "Congratulations! You have proved yourself to be a real stitch. You now have all the skills you need to find and keep secrets!";
text7 = _parent.getMessage("mg_ss7");
text7 = text7 != null ? text7 : "\"The Very Rare Stitch saw you!\" ";
text8 = _parent.getMessage("mg_ss8");
text8 = text8 != null ? text8 : "The Ghost Stitch got you!";
textOK = _parent.getMessage("label_ok");
textOK = textOK != null ? textOK : "OK";
textRound = _parent.getMessage("mg_rr1",[""]);
textRound = textRound != null ? textRound : "ROUND";
textScore = _parent.getMessage("score");
textScore = textScore != null ? textScore : "SCORE";
var ghost_got_you = new Sound(sndController);
ghost_got_you.attachSound("ghost_got_you");
var pick_up_bonus = new Sound(sndController);
pick_up_bonus.attachSound("pick_up_bonus");
var walk_over = new Sound(sndController);
walk_over.attachSound("walk_over");
var white_goul_saw_you = new Sound(sndController);
white_goul_saw_you.attachSound("white_goul_saw_you");
var text_appears = new Sound(sndController);
text_appears.attachSound("text_app");
var smokeSnd = new Sound(sndController);
smokeSnd.attachSound("smoke");
globalSound = new Sound(sndController);
