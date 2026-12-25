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
   if(blnGameOn && 0 < msgToPresent.length)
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
   if(_root.blnGameOn)
   {
      if(timeWarningAt < timer && timer - 1 / _root.frameRate < timeWarningAt)
      {
         clockSound.start();
      }
      _root.timer -= 1 / _root.frameRate;
      gameField._y += speedLow;
   }
   if(_root.timer >= 0)
   {
      _root.clock.text = Math.floor(_root.timer / 60);
      _root.clock.text += ":";
      var newText = String(Math.floor(_root.timer % 60));
      if(newText.length == 1)
      {
         newText = "0" + newText;
      }
      _root.clock.text += newText;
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
   var numResult = Math.floor(g_numRandomSeed * a_numMaxValue / g_C) % a_numMaxValue;
   return numResult;
}
function TEAEncrypt(src, key)
{
   var v = charsToLongs(strToChars(src));
   var k = charsToLongs(strToChars(key));
   var n = v.length;
   if(n == 0)
   {
      return "";
   }
   if(n == 1)
   {
      v[n++] = 0;
   }
   var z = v[n - 1];
   var y = v[0];
   var delta = 2654435769;
   var max32 = 4294967295;
   var mx;
   var e;
   var q = Math.floor(6 + 52 / n);
   var sum = 0;
   var sum2 = 0;
   while(0 < q--)
   {
      sum += delta;
      sum >>>= 0;
      e = sum >>> 2 & 3;
      var p = 0;
      while(p < n - 1)
      {
         y = v[p + 1];
         mx = (z >>> 5 ^ y << 2) + (y >>> 3 ^ z << 4) ^ (sum ^ y) + (k[p & 3 ^ e] ^ z);
         mx >>>= 0;
         v[p] += mx;
         v[p] >>>= 0;
         z = v[p];
         p++;
      }
      y = v[0];
      mx = (z >>> 5 ^ y << 2) + (y >>> 3 ^ z << 4) ^ (sum ^ y) + (k[p & 3 ^ e] ^ z);
      mx >>>= 0;
      v[n - 1] += mx;
      v[n - 1] >>>= 0;
      z = v[n - 1];
   }
   return charsToHex(longsToChars(v));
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
   var z = v[n - 1];
   var y = v[0];
   var delta = 2654435769;
   var mx;
   var e;
   var q = Math.floor(6 + 52 / n);
   var sum = q * delta;
   while(sum != 0)
   {
      e = sum >>> 2 & 3;
      var p = n - 1;
      while(0 < p)
      {
         z = v[p - 1];
         mx = (z >>> 5 ^ y << 2) + (y >>> 3 ^ z << 4) ^ (sum ^ y) + (k[p & 3 ^ e] ^ z);
         y = v[p] -= mx;
         p--;
      }
      z = v[n - 1];
      mx = (z >>> 5 ^ y << 2) + (y >>> 3 ^ z << 4) ^ (sum ^ y) + (k[p & 3 ^ e] ^ z);
      y = v[0] -= mx;
      sum -= delta;
   }
   return charsToStr(longsToChars(v));
}
function charsToLongs(chars)
{
   var temp = new Array(Math.ceil(chars.length / 4));
   var i = 0;
   while(i < temp.length)
   {
      temp[i] = chars[i * 4] + (chars[i * 4 + 1] << 8) + (chars[i * 4 + 2] << 16) + (chars[i * 4 + 3] << 24);
      i++;
   }
   return temp;
}
function longsToChars(longs)
{
   var codes = new Array();
   var i = 0;
   while(i < longs.length)
   {
      codes.push(longs[i] & 0xFF,longs[i] >>> 8 & 0xFF,longs[i] >>> 16 & 0xFF,longs[i] >>> 24 & 0xFF);
      i++;
   }
   return codes;
}
function charsToHex(chars)
{
   var result = new String("");
   var hexes = new Array("0","1","2","3","4","5","6","7","8","9","a","b","c","d","e","f");
   var i = 0;
   while(i < chars.length)
   {
      result += hexes[chars[i] >> 4] + hexes[chars[i] & 0x0F];
      i++;
   }
   return result;
}
function hexToChars(hex)
{
   var codes = new Array();
   var i = hex.substr(0,2) != "0x" ? 0 : 2;
   while(i < hex.length)
   {
      codes.push(parseInt(hex.substr(i,2),16));
      i += 2;
   }
   return codes;
}
function charsToStr(chars)
{
   var result = new String("");
   var i = 0;
   while(i < chars.length)
   {
      result += String.fromCharCode(chars[i]);
      i++;
   }
   return result;
}
function strToChars(str)
{
   var codes = new Array();
   var i = 0;
   while(i < str.length)
   {
      codes.push(str.charCodeAt(i));
      i++;
   }
   return codes;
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
   set(soundName,new Sound(this));
   eval(soundName).attachSound(soundName);
   numSounds++;
}
_global.chaseGame = this;
globalSound = new Sound(this);
globalSound.attachSound();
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
      if(this.interval < getTimer() - this.startTime)
      {
         delete this.onEnterFrame;
         this.play();
      }
   };
};
MovieClip.prototype.zoom = function(mc, end, time)
{
   var beginX = mc._xscale;
   var beginY = mc._yscale;
   tweenXscale = new mx.transitions.Tween(mc,"_xscale",mx.transitions.easing.Strong.easeOut,beginX,end,time);
   tweenYscale = new mx.transitions.Tween(mc,"_yscale",mx.transitions.easing.Strong.easeOut,beginY,end,time);
};
MovieClip.prototype.slideIn = function(mc, beginX, time)
{
   var endX = mc._x;
   tweenX = new mx.transitions.Tween(mc,"_x",mx.transitions.easing.Strong.easeOut,beginX,endX,time);
};
MovieClip.prototype.slideUp = function(mc, beginY, time)
{
   var endY = mc._y;
   tweenY = new mx.transitions.Tween(mc,"_y",mx.transitions.easing.Strong.easeOut,beginY,endY,time);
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
var g_sndGlobalSound = new Sound(this);
MovieClip.prototype.tabEnabled = false;
Button.prototype.tabEnabled = false;
textField.prototype.tabEnabled = false;
createSound("ghost_got_you");
createSound("white_goul_saw_you");
createSound("text_appears");
createSound("pointsSound");
createSound("thisSound");
createSound("thisgSound");
createSound("thisGhostSound");
createSound("pointsSound");
text_appears.start();
