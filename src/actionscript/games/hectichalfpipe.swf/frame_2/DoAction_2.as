_root.msgLevel = _parent.getMessage("level");
if(_root.msgLevel == undefined)
{
   _root.msgLevel = "level";
}
_root.msgSkip = _parent.getMessage("mg_halfpipe10");
if(_root.msgSkip == undefined)
{
   _root.msgSkip = "skip";
}
_root.msgSweetAir = _parent.getMessage("mg_halfpipe1");
if(_root.msgSweetAir == undefined)
{
   _root.msgSweetAir = "Sweet Air!";
}
_root.msgWipeOut = _parent.getMessage("mg_halfpipe2");
if(_root.msgWipeOut == undefined)
{
   _root.msgWipeOut = "Wipe Out";
}
_root.msgBonusHeight = _parent.getMessage("mg_halfpipe3");
if(_root.msgBonusHeight == undefined)
{
   _root.msgBonusHeight = "Bonus Height";
}
_root.msgPoints = _parent.getMessage("mg_halfpipe4");
if(_root.msgPoints == undefined)
{
   _root.msgPoints = "points";
}
_root.msgBonusTrick = _parent.getMessage("mg_halfpipe5");
if(_root.msgBonusTrick == undefined)
{
   _root.msgBonusTrick = "BonusTrick";
}
_root.msgYouWin = _parent.getMessage("mg_halfpipe6");
if(_root.msgYouWin == undefined)
{
   _root.msgYouWin = "YouWin!";
}
_root.msgTotalRipper = _parent.getMessage("mg_halfpipe7");
if(_root.msgTotalRipper == undefined)
{
   _root.msgTotalRipper = "Total Ripper";
}
_root.msgTimesUp = _parent.getMessage("mg_halfpipe8");
if(_root.msgTimesUp == undefined)
{
   _root.msgTimesUp = "Times Up";
}
_root.msgYouFailed = _parent.getMessage("mg_halfpipe9");
if(_root.msgYouFailed == undefined)
{
   _root.msgYouFailed = "You Failed";
}
_root.msgSkip = _parent.getMessage("mg_halfpipe10");
if(_root.msgSkip == undefined)
{
   _root.msgSkip = "skip";
}
_root.msgReady = _parent.getMessage("mg_halfpipe11a");
if(_root.msgReady == undefined)
{
   _root.msgReady = "Ready    ?";
}
_root.msgGo = _parent.getMessage("mg_halfpipe11b");
if(_root.msgGo == undefined)
{
   _root.msgGo = "Go   !";
}
var roundObj = {};
roundObj.r0 = _parent.getMessage("mg_halfpipe12");
if(roundObj.r0 == undefined)
{
   roundObj.r0 = "Round 0 text";
}
roundObj.r1 = _parent.getMessage("mg_halfpipe13");
if(roundObj.r1 == undefined)
{
   roundObj.r1 = "Round 1 text";
}
roundObj.r2 = _parent.getMessage("mg_halfpipe14a");
if(roundObj.r2 == undefined)
{
   roundObj.r2 = "Round 2 text";
}
roundObj.r3 = _parent.getMessage("mg_halfpipe14b");
if(roundObj.r3 == undefined)
{
   roundObj.r3 = "Round 3 text";
}
roundObj.r4 = _parent.getMessage("mg_halfpipe14c");
if(roundObj.r4 == undefined)
{
   roundObj.r4 = "Round 4 text";
}
roundObj.r5 = _parent.getMessage("mg_halfpipe14d");
if(roundObj.r5 == undefined)
{
   roundObj.r5 = "Round 5 text";
}
roundObj.r6 = _parent.getMessage("mg_halfpipe15");
if(roundObj.r6 == undefined)
{
   roundObj.r6 = "final round text";
}
_root.msgTricks = _parent.getMessage("mg_halfpipe16");
if(_root.msgTricks == undefined)
{
   _root.msgTricks = "Tricks";
}
var trickObj = {};
trickObj.t1 = _parent.getMessage("mg_halfpipe17");
if(trickObj.t1 == undefined)
{
   trickObj.t1 = "Back Snow Roll";
}
trickObj.t2 = _parent.getMessage("mg_halfpipe18");
if(trickObj.t2 == undefined)
{
   trickObj.t2 = "Front Snow Roll";
}
trickObj.t3 = _parent.getMessage("mg_halfpipe19");
if(trickObj.t3 == undefined)
{
   trickObj.t3 = "Flurry-Flip";
}
trickObj.t4 = _parent.getMessage("mg_halfpipe20");
if(trickObj.t4 == undefined)
{
   trickObj.t4 = "Nose-Grab Spinner";
}
trickObj.t5 = _parent.getMessage("mg_halfpipe21");
if(trickObj.t5 == undefined)
{
   trickObj.t5 = "Reverse Nose-Grab Spinner";
}
trickObj.t6 = _parent.getMessage("mg_halfpipe22");
if(trickObj.t6 == undefined)
{
   trickObj.t6 = "Helicopter";
}
trickObj.t7 = _parent.getMessage("mg_halfpipe23");
if(trickObj.t7 == undefined)
{
   trickObj.t7 = "Goofy Helicopter";
}
trickObj.t8 = _parent.getMessage("mg_halfpipe24");
if(trickObj.t8 == undefined)
{
   trickObj.t8 = "Snowflake Swimmer";
}
trickObj.t9 = _parent.getMessage("mg_halfpipe25");
if(trickObj.t9 == undefined)
{
   trickObj.t9 = "Flurry Freakout";
}
trickObj.t10 = _parent.getMessage("mg_halfpipe26");
if(trickObj.t10 == undefined)
{
   trickObj.t10 = "Reverse Flurry Freakout";
}
trickObj.t11 = _parent.getMessage("mg_halfpipe27");
if(trickObj.t11 == undefined)
{
   trickObj.t11 = "Double Flipper";
}
trickObj.t12 = _parent.getMessage("mg_halfpipe28");
if(trickObj.t12 == undefined)
{
   trickObj.t12 = "Tripple Flipple";
}
_root.msgResume = _parent.getMessage("mg_halfpipe29");
if(_root.msgResume == undefined)
{
   _root.msgResume = "resume";
}
_root.msgMovesIKnow = _parent.getMessage("mg_halfpipe30");
if(_root.msgMovesIKnow == undefined)
{
   _root.msgMovesIKnow = "MovesIKnow";
}
_root.msgTotalPoints = _parent.getMessage("mg_halfpipe31");
if(_root.msgTotalPoints == undefined)
{
   _root.msgTotalPoints = "Total Points";
}
var abs = 0;
var lineLimit = 468;
var tempcurrentpoints = 0;
var tempcounter = 0;
this.onEnterFrame = function()
{
   game_obj._prevH = game_obj._nextH;
   game_obj._nextHeight = hero.myMovementVector.yLoc;
   game_obj._nextH = Math.abs(game_obj._nextHeight) >= Math.abs(game_obj._prevHeight);
   game_obj._prevHeight = hero.myMovementVector.yLoc;
   game_obj._heightBonus = heightFt >= (level == 1 ? 6 : 25) && game_obj._nextH != game_obj._prevH;
   if(game_obj._heightBonus && blnGameOn && 9 + Math.floor((heightFt - 25) / 3) != 2)
   {
      effectClearText(_root.bonusHeightEffect.txt, "Bonus Height +" + (9 + Math.floor((heightFt - 25) / 3)) + " points", 18, "num");
      bigAir.start();
      currentpoints += 9 + Math.floor((heightFt - 25) / 3);
   }
   if(level == 1 && currentpoints >= 60 && blnGameOn)
   {
      winSound.start();
      Mouse.show();
      displayMsg(_root.msgSweetAir, 30, "_root.endLevel");
      stdDisplayMsg.redOut.gotoAndPlay("blackOutFrame");
      blnGameOn = false;
   }
   if(!blnHeroFell)
   {
      runTimer();
   }
   if(levelPoints > currentpoints)
   {
      scoremeter._width = lineLimit * (currentpoints / levelPoints);
      if(currentpoints / levelPoints > 0.5 && currentpoints / levelPoints < 1)
      {
         scoremeter.gotoAndStop("yellow");
      }
   }
   if(levelPoints <= currentpoints)
   {
      scoremeter._width = lineLimit;
      scoremeter.gotoAndStop("green");
   }
   if(currentpoints > 0 && blnGameOn)
   {
      tempcurrentpoints += (1.1 - _global.audienceForgiveness) * 5;
      tempcurrentpoints %= 40;
      if(tempcurrentpoints > 15)
      {
         currentpoints--;
         tempcurrentpoints = 0;
      }
   }
   if(!BlnTrainingOn && !blnPauseOn)
   {
      tempcounter++;
      A_RequestedTrick();
   }
   cursor._x = currentSpotX = _xmouse;
   cursor._y = currentSpotY = _ymouse;
   if(blnGameOn)
   {
      controlMouseMovement();
      calculateNewPosition();
      dynamicPoints = points + currentpoints;
   }
};
