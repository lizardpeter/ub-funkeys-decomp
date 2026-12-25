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
   endContainer.createEmptyMovieClip("mcGameEnd", 100);
   if(freeplayid != undefined)
   {
      downloadURL += affiliateId;
   }
   var _loc1_ = new Array();
   _loc1_ = endURL.split(".");
   var _loc2_ = _loc1_[_loc1_.length - 1];
   if(_loc2_ == "aspx" || _loc2_ == "html")
   {
      getURL(endURL, "_self");
   }
   else
   {
      endContainer.mcGameEnd.loadMovie(endURL, mcGameEnd);
      endContainer.playAgain = playAgain;
   }
}
function displayMsg(myMsg, myTime, myFunction, myBtn1, myBtnFunction1, myBtn2, myBtnFunction2)
{
   if(msgTextStartHeight == undefined)
   {
      msgTextStartHeight = stdDisplayMsg.myTextField.myTextField._y;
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
            eval("myBtnFunction1")();
         };
      }
      if(myBtn2 != undefined)
      {
         eval("stdDisplayMsg." + myBtn2)._visible = true;
         eval("stdDisplayMsg." + myBtn2).onRelease = function()
         {
            stdDisplayMsg.gotoAndStop("removeMeFrame");
            eval("myBtnFunction2")();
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
   set("blnShowed" + helpName + "HM", false);
   set(helpName + "Msg", helpMsg);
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
         set("blnShowed" + helpName + "HM", true);
         helpMessage.helpTextField.text = eval(helpName + "Msg");
         helpMessage.helpImage.holder.removeMovieClip();
         helpMessage.helpImage.createEmptyMovieClip("holder", 1);
         helpMessage.helpImage.holder.attachMovie(helpName, "img", 1);
         blnGameOn = false;
         helpMessage.gotoAndPlay(2);
      }
   }
}
function createKeyboardCommand(keyFunctionName, keyFunctionMsg, defaultAsciValue, smooth)
{
   set(keyFunctionName + "Obj", new KeyboardCommand(keyFunctionName, keyFunctionMsg, defaultAsciValue));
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
   for(countKeyss = 0; countKeyss < smoothKeyboardCommands.length; countKeyss++)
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
   }
}
function pressKey(theKey)
{
   for(countKeys = 0; countKeys < keyboardCommands.length; countKeys++)
   {
      if(keyboardCommands[countKeys].myAsciKey == theKey)
      {
         commandToDo = eval(keyboardCommands[countKeys].myName + "Function");
         commandToDo();
      }
   }
}
function generateChangeKeyControls(boardName)
{
   for(countKeys = 0; countKeys < keyboardCommands.length; countKeys++)
   {
      eval(boardName).attachMovie("keyCommandChanger", keyboardCommands[countKeys].myName + "Changer", countKeys);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer._x", eval(boardName + ".KCBackground")._x);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer._y", eval(boardName + ".KCBackground")._y + eval(boardName + "." + keyboardCommands[countKeys].myName + "Changer")._height * countKeys);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer.myMsg", keyboardCommands[countKeys].myMsg);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer.myAsciKey", keyboardCommands[countKeys].myAsciKey);
      set(boardName + "." + keyboardCommands[countKeys].myName + "Changer.myName", keyboardCommands[countKeys].myName);
   }
   for(countKeyss = 0; countKeyss < smoothKeyboardCommands.length; countKeyss++)
   {
      eval(boardName).attachMovie("keyCommandChanger", smoothKeyboardCommands[countKeyss].myName + "Changer", countKeys + countKeyss);
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer._x", eval(boardName + ".KCBackground")._x);
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer._y", eval(boardName + ".KCBackground")._y + eval(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer")._height * (countKeys + countKeyss));
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer.myMsg", smoothKeyboardCommands[countKeyss].myMsg);
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer.myAsciKey", smoothKeyboardCommands[countKeyss].myAsciKey);
      set(boardName + "." + smoothKeyboardCommands[countKeyss].myName + "Changer.myName", smoothKeyboardCommands[countKeyss].myName);
   }
   set(boardName + ".KCBackground._width", eval(boardName + "." + keyboardCommands[0].myName + "Changer")._width);
   set(boardName + ".KCBackground._height", eval(boardName + "." + keyboardCommands[0].myName + "Changer")._height * (keyboardCommands.length + smoothKeyboardCommands.length));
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
function createSound(soundName, myVol, isMusic)
{
   if(isMusic)
   {
      sndController.musicController.createEmptyMovieClip(soundName, numSounds + 1);
      set(soundName, new Sound(eval("sndController.musicController." + soundName)));
   }
   else
   {
      sndController.soundController.createEmptyMovieClip(soundName, numSounds + 1);
      set(soundName, new Sound(eval("sndController.soundController." + soundName)));
   }
   eval(soundName).attachSound(soundName);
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
   globalMusic.setVolume(0);
}
function runTimer()
{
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
   }
}
function dummyInitFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   numEnemyActions = enemyActionArray.length;
   numResponseActions = 0;
   moveSpeed = 1;
   enemyAiTime = 0;
   maxLeft = -30;
   maxRight = 30;
   enemyAction = "rest";
}
function thugInitFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   enemyActionArray[0] = new EnemyAction("stepRight", 120, "rest");
   enemyActionArray[1] = new EnemyAction("stepLeft", 120, "rest");
   enemyActionArray[2] = new EnemyAction("dodgeLeft", 220, "rest");
   enemyActionArray[3] = new EnemyAction("dodgeRight", 220, "rest");
   enemyActionArray[4] = new EnemyAction("jabRight", 120, "rest");
   enemyActionArray[5] = new EnemyAction("roundhouseLeft", 220, "rest");
   enemyActionArray[6] = new EnemyAction("roundhouseRight", 220, "rest");
   numEnemyActions = enemyActionArray.length;
   enemyActionArray[7] = new EnemyAction("roundhouseLeft", 0, "dazed");
   enemyActionArray[8] = new EnemyAction("dodgeLeft", 0, "upperCut");
   numResponseActions = 2;
   moveSpeed = 5;
   enemyAiTime = 0;
   maxLeft = -30;
   maxRight = 30;
   enemyAction = "rest";
}
function thugResponseInitFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   enemyActionArray[0] = new EnemyAction("stepRight", 220, "rest");
   enemyActionArray[1] = new EnemyAction("stepLeft", 220, "rest");
   enemyActionArray[2] = new EnemyAction("jabRight", 70, "rest");
   enemyActionArray[3] = new EnemyAction("jabLeft", 70, "rest");
   numEnemyActions = enemyActionArray.length;
   enemyActionArray[4] = new EnemyAction("roundhouseLeft", 0, "dazed");
   numResponseActions = 1;
   moveSpeed = 5;
   enemyAiTime = 0;
   maxLeft = -30;
   maxRight = 30;
   enemyAction = "rest";
}
function bossInitFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   enemyActionArray[0] = new EnemyAction("dodgeLeft", 220, "rest");
   enemyActionArray[1] = new EnemyAction("dodgeRight", 220, "rest");
   enemyActionArray[2] = new EnemyAction("headButt", 500, "rest");
   enemyActionArray[3] = new EnemyAction("jabRight", 120, "rest");
   enemyActionArray[4] = new EnemyAction("roundhouseLeft", 320, "rest");
   numEnemyActions = enemyActionArray.length;
   enemyActionArray[5] = new EnemyAction("roundhouseLeft", 0, "dazed");
   enemyActionArray[6] = new EnemyAction("dodgeLeft", 0, "upperCut");
   numResponseActions = 2;
   moveSpeed = 3;
   enemyAiTime = 0;
   maxLeft = -30;
   maxRight = 30;
   enemyAction = "rest";
}
function bossDodgerFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   enemyActionArray[0] = new EnemyAction("headButt", 500, "rest");
   enemyActionArray[1] = new EnemyAction("jabRight", 120, "rest");
   enemyActionArray[2] = new EnemyAction("roundhouseLeft", 320, "rest");
   enemyActionArray[3] = new EnemyAction("roundhouseRight", 320, "rest");
   enemyActionArray[4] = new EnemyAction("roundhouseLeft", 100, "dodgeLeft");
   enemyActionArray[5] = new EnemyAction("roundhouseRight", 100, "dodgeRight");
   numEnemyActions = enemyActionArray.length;
   enemyActionArray[6] = new EnemyAction("dodgeRight", 0, "jabRight");
   enemyActionArray[7] = new EnemyAction("dodgeLeft", 0, "jabLeft");
   enemyActionArray[8] = new EnemyAction("dodgeLeft", 0, "upperCut");
   numResponseActions = 3;
   moveSpeed = 3;
   enemyAiTime = 0;
   maxLeft = -30;
   maxRight = 30;
   enemyAction = "rest";
}
function smoothEasyInitFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   enemyActionArray[1] = new EnemyAction("jabRight", 120, "rest");
   enemyActionArray[2] = new EnemyAction("roundhouseLeft", 250, "rest");
   enemyActionArray[3] = new EnemyAction("roundhouseRight", 250, "rest");
   enemyActionArray[4] = new EnemyAction("uppercut", 20, "comboready");
   numEnemyActions = enemyActionArray.length;
   enemyActionArray[5] = new EnemyAction("stepLeft", 0, "jabRight");
   enemyActionArray[6] = new EnemyAction("stepRight", 0, "jabLeft");
   enemyActionArray[7] = new EnemyAction("uppercut", 0, "dazed");
   numResponseActions = 3;
   moveSpeed = 7;
   enemyAiTime = 0;
   maxLeft = -25;
   maxRight = 30;
   enemyAction = "rest";
}
function smoothOperatorInitFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   enemyActionArray[1] = new EnemyAction("jabRight", 120, "rest");
   enemyActionArray[2] = new EnemyAction("roundhouseLeft", 250, "rest");
   enemyActionArray[3] = new EnemyAction("roundhouseRight", 250, "rest");
   enemyActionArray[4] = new EnemyAction("uppercut", 20, "comboready");
   numEnemyActions = enemyActionArray.length;
   enemyActionArray[5] = new EnemyAction("stepLeft", 0, "jabRight");
   enemyActionArray[6] = new EnemyAction("stepRight", 0, "jabLeft");
   enemyActionArray[7] = new EnemyAction("stepLeft", 0, "roundhouseRight");
   enemyActionArray[8] = new EnemyAction("stepRight", 0, "roundhouseLeft");
   enemyActionArray[9] = new EnemyAction("uppercut", 0, "dazed");
   enemyActionArray[10] = new EnemyAction("jabRight", 0, "upperCut");
   numResponseActions = 6;
   moveSpeed = 7;
   enemyAiTime = 0;
   maxLeft = -25;
   maxRight = 30;
   enemyAction = "rest";
}
function maggieInitFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   enemyActionArray[0] = new EnemyAction("dodgeLeft", 420, "rest");
   enemyActionArray[1] = new EnemyAction("dodgeRight", 420, "rest");
   enemyActionArray[2] = new EnemyAction("kick", 800, "rest");
   enemyActionArray[3] = new EnemyAction("jabLeft", 80, "rest");
   enemyActionArray[4] = new EnemyAction("jabRight", 80, "rest");
   numEnemyActions = enemyActionArray.length;
   enemyActionArray[5] = new EnemyAction("dodgeRight", 0, "jabRight");
   enemyActionArray[6] = new EnemyAction("dodgeLeft", 0, "jabLeft");
   enemyActionArray[7] = new EnemyAction("dodgeRight", 0, "roundhouseRight");
   enemyActionArray[8] = new EnemyAction("dodgeLeft", 0, "roundhouseLeft");
   enemyActionArray[9] = new EnemyAction("kick", 0, "dazed");
   enemyActionArray[10] = new EnemyAction("dodgeLeft", 0, "upperCut");
   numResponseActions = 6;
   moveSpeed = 4;
   enemyAiTime = 0;
   maxLeft = -30;
   maxRight = 30;
   enemyAction = "rest";
}
function gabrielInitFunction()
{
   enemyHitAreas = new Array();
   enemyHitAreas[0] = enemyMc.enemyMc.hitArea0;
   enemyHitAreas[0].doHitFunction = function(damage)
   {
      doHitEnemy(damage);
      if(blnGameOn)
      {
         if(++enemyDazeLevel > hitsToDaze)
         {
            enemyAction = "dazed";
            enemyDazeLevel = 0;
            enemyMc.enemyMc.gotoAndPlay("dazedFrame");
         }
         else
         {
            enemyAction = "hit";
            enemyMc.enemyMc.gotoAndPlay("hitFrame");
         }
      }
   };
   numEnemyHitAreas = enemyHitAreas.length;
   enemyActionArray = new Array();
   enemyActionArray[0] = new EnemyAction("stepRight", 120, "rest");
   enemyActionArray[1] = new EnemyAction("stepLeft", 120, "rest");
   enemyActionArray[2] = new EnemyAction("jabRight", 120, "rest");
   enemyActionArray[3] = new EnemyAction("roundhouseLeft", 300, "rest", "comboready", "stepLeft");
   enemyActionArray[4] = new EnemyAction("roundhouseRight", 300, "rest", "comboready", "stepRight");
   enemyActionArray[5] = new EnemyAction("uppercut", 220, "comboready");
   numEnemyActions = enemyActionArray.length;
   enemyActionArray[6] = new EnemyAction("stepLeft", 0, "jabRight");
   enemyActionArray[7] = new EnemyAction("stepRight", 0, "jabLeft");
   enemyActionArray[8] = new EnemyAction("uppercut", 0, "dazed");
   enemyActionArray[9] = new EnemyAction("stepLeft", 0, "upperCut");
   numResponseActions = 4;
   moveSpeed = 7;
   enemyAiTime = 0;
   maxLeft = -30;
   maxRight = 30;
   enemyAction = "rest";
}
function stepMoveFunction()
{
   if(enemyDazeLevel > 0)
   {
      enemyDazeLevel -= dazeCountdown;
   }
   if(enemyAction == "stepLeft")
   {
      enemyx -= moveSpeed;
      if(enemyx < maxLeft)
      {
         enemyx = maxLeft;
      }
      enemyMc._x = enemyx;
   }
   else if(enemyAction == "stepRight")
   {
      enemyx += moveSpeed;
      if(enemyx > maxRight)
      {
         enemyx = maxRight;
      }
      enemyMc._x = enemyx;
   }
   enemyAiTime += currentEnemy.mySpeed;
   if(heroAction != "rest" && enemyAction == "rest")
   {
      aiHolder = enemyActionArray[numEnemyActions + random(numResponseActions)];
      if(aiHolder.myOkArray[heroAction] == 1)
      {
         if(enemyAiTime > aiHolder.myChance)
         {
            enemyAction = aiHolder.myAction;
            enemyMc.enemyMc.gotoAndPlay(enemyAction + "Frame");
            aiHolder.myChance += aiHolder.myLikelyhood;
         }
      }
   }
   aiHolder = enemyActionArray[random(numEnemyActions)];
   if(aiHolder.myOkArray[enemyAction] == 1)
   {
      if(enemyAiTime > aiHolder.myChance)
      {
         enemyAction = aiHolder.myAction;
         enemyMc.enemyMc.gotoAndPlay(enemyAction + "Frame");
         aiHolder.myChance += aiHolder.myLikelyhood;
      }
   }
}
function floatMoveFunction()
{
   if(enemyDazeLevel > 0)
   {
      enemyDazeLevel -= dazeCountdown;
   }
   enemyx += moveSpeed;
   if(enemyx < maxLeft)
   {
      enemyx = maxLeft;
      moveSpeed *= -1;
   }
   if(enemyx > maxRight)
   {
      enemyx = maxRight;
      moveSpeed *= -1;
   }
   enemyMc._x = enemyx;
   if(heroAction != "rest" && enemyAction == "rest")
   {
      aiHolder = enemyActionArray[numEnemyActions + random(numResponseActions)];
      if(aiHolder.myOkArray[heroAction] == 1)
      {
         if(enemyAiTime > aiHolder.myChance)
         {
            enemyAction = aiHolder.myAction;
            enemyMc.enemyMc.gotoAndPlay(enemyAction + "Frame");
            aiHolder.myChance += aiHolder.myLikelyhood;
         }
      }
   }
   enemyAiTime += currentEnemy.mySpeed;
   aiHolder = enemyActionArray[random(numEnemyActions)];
   if(aiHolder.myOkArray[enemyAction] == 1)
   {
      if(enemyAiTime > aiHolder.myChance)
      {
         enemyAction = aiHolder.myAction;
         enemyMc.enemyMc.gotoAndPlay(enemyAction + "Frame");
         aiHolder.myChance += aiHolder.myLikelyhood;
      }
   }
}
function danceMoveFunction()
{
   if(enemyDazeLevel > 0)
   {
      enemyDazeLevel -= dazeCountdown;
   }
   if(enemyAction == "rest")
   {
      enemyx += moveSpeed;
      if(enemyx < maxLeft)
      {
         enemyx = maxLeft;
         moveSpeed *= -1;
      }
      if(enemyx > maxRight)
      {
         enemyx = maxRight;
         moveSpeed *= -1;
      }
      enemyMc._x = enemyx;
   }
   if(heroAction != "rest" && enemyAction == "rest")
   {
      aiHolder = enemyActionArray[numEnemyActions + random(numResponseActions)];
      if(aiHolder.myOkArray[heroAction] == 1)
      {
         if(enemyAiTime > aiHolder.myChance)
         {
            enemyAction = aiHolder.myAction;
            enemyMc.enemyMc.gotoAndPlay(enemyAction + "Frame");
            aiHolder.myChance += aiHolder.myLikelyhood;
         }
      }
   }
   enemyAiTime += currentEnemy.mySpeed;
   aiHolder = enemyActionArray[random(numEnemyActions)];
   if(aiHolder.myOkArray[enemyAction] == 1)
   {
      if(enemyAiTime > aiHolder.myChance)
      {
         enemyAction = aiHolder.myAction;
         enemyMc.enemyMc.gotoAndPlay(enemyAction + "Frame");
         aiHolder.myChance += aiHolder.myLikelyhood;
      }
   }
}
_quality = "BEST";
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
puzzle_XML = new XML();
puzzle_XML.ignoreWhite = true;
puzzle_XML.onLoad = function(success)
{
   if(success)
   {
      loadPuzzleValues();
      gotoAndPlay("playGameFrame");
   }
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
g_sndGlobalSound = new Sound(this);
var soundsArray = new Array();
sndController.musicController.removeMovieClip();
sndController.createEmptyMovieClip("musicController", 5);
var globalMusic = new Sound(sndController.musicController);
sndController.soundController.removeMovieClip();
sndController.createEmptyMovieClip("soundController", 10);
var globalSound = new Sound(sndController.soundController);
var g_A = 3423313;
var g_C = 2435;
if(g_numRandomSeed == undefined)
{
   g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
}
var startX = 0;
var startY = 0;
var gameWidth = 640;
var gameHeight = 480;
var frameRate = 30;
var msgX = 0;
var msgY = 0;
g_fSetGameSize(gameWidth, gameHeight);
var xmlName = "radicaboxing_puzzle.xml";
var strRules = "    ";
var timeWarningAt = 5;
var blnStartGame = false;
var blnGameOver = false;
var blnGameOn = false;
var level = 0;
var points = 0;
var highestPoints = 0;
var lives = 3;
var timer = 450;
var hitsToDazeHero = 6;
var levelArray = new Array();
var enemyArray = new Array();
var numPlays = 0;
var numWins = 0;
var heroAction = "rest";
var enemyAction = "rest";
var enemyHitAreas = new Array();
var heroHitAreas = new Array();
var numHeroHitAreas;
var numEnemyHitAreas;
var heroHitPoints;
var enemyHitPoints;
var heroPowerLevel = 0;
var maxPowerLevel = 20;
var heroDazeLevel = 0;
var enemyDazeLevel = 0;
var heroHitsToDaze = 20;
var dazeCountdown = 0.01;
var my_date = new Date();
var blnMouseDown = false;
var startSpotX = 0;
var startSpotY = 0;
var releaseSpotX = 0;
var releaseSpotY = 0;
var vDamper = 1.5;
var pressTime = 0;
var numSplashes = 100;
createSound("clickSound", 100, false);
createSound("overSound", 100, false);
createSound("dodgeSound", 70, false);
createSound("knockOutSound", 100, false);
createSound("hit5Sound", 100, false);
createSound("hit2Sound", 100, false);
createSound("hit3Sound", 100, false);
createSound("hit1Sound", 100, false);
createSound("explosionSound", 70, false);
createSound("hit6Sound", 100, false);
createSound("hit4sound", 100, false);
createSound("missSound", 70, false);
createSound("loseSound", 70, false);
createSound("winSound", 70, false);
createSound("heroGruntSound0", 70, false);
createSound("heroGruntSound1", 70, false);
createSound("heroGruntSound2", 70, false);
createSound("enemyMGruntSound0", 70, false);
createSound("enemyMGruntSound1", 70, false);
createSound("enemyMGruntSound2", 70, false);
createSound("fullPowerSound", 70, false);
var bonusChance = 20;
var speedBonusCountdown = 0;
var lightStepCountdown = 0;
