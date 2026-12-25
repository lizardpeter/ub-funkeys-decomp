function loadMusic(num)
{
   var _loc1_ = _parent;
   switch(num)
   {
      case 0:
         songName = "Dancing Queen 1 extend.mp3";
         composer = _loc1_.getMessage("mg_mix19");
         if(composer == undefined)
         {
            composer = "Mix Master Scratch";
         }
         myTitle = _loc1_.getMessage("mg_mix14");
         if(myTitle == undefined)
         {
            myTitle = "The Funkeys' Funk";
         }
         scoreRequired = 0;
         songInfoText2 = _loc1_.getMessage("mg_mix9");
         if(songInfoText2 == undefined)
         {
            songInfoText2 = "How we funk in Funkeystown!";
         }
         beatRate = 522;
         songOffset = -20;
         endRest = 4500;
         switch(skillLevel)
         {
            case 0:
               beat0Likleyhood = new Array(8, 0, 0, 0, 0);
               beat1Likleyhood = new Array(0, 0, 0, 0, 0);
               break;
            case 1:
               beat0Likleyhood = new Array(8, 0, 0, 0, 0);
               beat1Likleyhood = new Array(4, 0, 0, 0, 0);
               break;
            case 2:
               beat0Likleyhood = new Array(8, 1, 0, 0, 0);
               beat1Likleyhood = new Array(8, 1, 0, 0, 0);
               break;
            case 3:
               beat0Likleyhood = new Array(9, 3, 0, 0, 0);
               beat1Likleyhood = new Array(9, 2, 0, 0, 0);
               break;
            case 4:
               beat0Likleyhood = new Array(10, 4, 0, 0, 0);
               beat1Likleyhood = new Array(9, 3, 0, 0, 0);
               break;
         }
         return;
      case 1:
         songName = "Dancing Queen 2 extend.mp3";
         composer = _loc1_.getMessage("mg_mix20");
         if(composer == undefined)
         {
            composer = "DJ Xener";
         }
         myTitle = _loc1_.getMessage("mg_mix15");
         if(myTitle == undefined)
         {
            myTitle = "Laputta Station Celebration";
         }
         scoreRequired = 0;
         songInfoText2 = _loc1_.getMessage("mg_mix10");
         if(songInfoText2 == undefined)
         {
            songInfoText2 = "Jump Up and Dance like you've been beamed up!";
         }
         beatRate = 500;
         songOffset = 300;
         endRest = 5500;
         switch(skillLevel)
         {
            case 0:
               beat0Likleyhood = new Array(8, 0, 0, 0, 0);
               beat1Likleyhood = new Array(0, 0, 0, 0, 0);
               break;
            case 1:
               beat0Likleyhood = new Array(9, 0, 0, 0, 0);
               beat1Likleyhood = new Array(3, 0, 0, 0, 0);
               break;
            case 2:
               beat0Likleyhood = new Array(9, 3, 0, 0, 0);
               beat1Likleyhood = new Array(4, 0, 0, 0, 0);
               break;
            case 3:
               beat0Likleyhood = new Array(10, 5, 0, 0, 0);
               beat1Likleyhood = new Array(7, 0, 0, 0, 0);
               break;
            case 4:
               beat0Likleyhood = new Array(10, 7, 0, 0, 0);
               beat1Likleyhood = new Array(8, 2, 0, 0, 0);
               break;
         }
         return;
      case 2:
         songName = "Dancing Queen 3 extend.mp3";
         composer = _loc1_.getMessage("mg_mix21");
         if(composer == undefined)
         {
            composer = "DJ Twinx's Techno";
         }
         myTitle = _loc1_.getMessage("mg_mix16");
         if(myTitle == undefined)
         {
            myTitle = "Kelpy Basin Boogie";
         }
         scoreRequired = 0;
         songInfoText2 = _loc1_.getMessage("mg_mix11");
         if(songInfoText2 == undefined)
         {
            songInfoText2 = "Sway to the beat til the tide turns!";
         }
         beatRate = 531;
         songOffset = 400;
         scoreRequired = 0;
         endRest = 7000;
         switch(skillLevel)
         {
            case 0:
               beat0Likleyhood = new Array(9, 0, 0, 0, 0);
               beat1Likleyhood = new Array(0, 0, 0, 0, 0);
               break;
            case 1:
               beat0Likleyhood = new Array(10, 0, 0, 0, 0);
               beat1Likleyhood = new Array(2, 0, 0, 0, 0);
               break;
            case 2:
               beat0Likleyhood = new Array(10, 4, 0, 0, 0);
               beat1Likleyhood = new Array(5, 0, 0, 0, 0);
               break;
            case 3:
               beat0Likleyhood = new Array(10, 6, 0, 0, 0);
               beat1Likleyhood = new Array(7, 1, 0, 0, 0);
               break;
            case 4:
               beat0Likleyhood = new Array(10, 7, 0, 0, 0);
               beat1Likleyhood = new Array(8, 3, 0, 0, 0);
               break;
         }
         return;
      case 3:
         songName = "Dancing Queen 4 extend.mp3";
         composer = _loc1_.getMessage("mg_mix22");
         if(composer == undefined)
         {
            composer = "DJ Boggle Breakdown";
         }
         myTitle = _loc1_.getMessage("mg_mix17");
         if(myTitle == undefined)
         {
            myTitle = "Magma Gorge Groove";
         }
         scoreRequired = 0;
         songInfoText2 = _loc1_.getMessage("mg_mix12");
         if(songInfoText2 == undefined)
         {
            songInfoText2 = "Dancing so hot that you're cool!";
         }
         beatRate = 513;
         songOffset = 300;
         endRest = 7500;
         switch(skillLevel)
         {
            case 0:
               beat0Likleyhood = new Array(0, 0, 0, 0, 0);
               beat1Likleyhood = new Array(8, 0, 0, 0, 0);
               break;
            case 1:
               beat0Likleyhood = new Array(4, 0, 0, 0, 0);
               beat1Likleyhood = new Array(8, 0, 0, 0, 0);
               break;
            case 2:
               beat0Likleyhood = new Array(5, 0, 0, 0, 0);
               beat1Likleyhood = new Array(9, 2, 0, 0, 0);
               break;
            case 3:
               beat0Likleyhood = new Array(8, 3, 0, 0, 0);
               beat1Likleyhood = new Array(9, 5, 0, 0, 0);
               break;
            case 4:
               beat0Likleyhood = new Array(9, 7, 0, 0, 0);
               beat1Likleyhood = new Array(10, 7, 0, 0, 0);
               break;
         }
         return;
      case 4:
         songName = "Dancing Queen 5 extend.mp3";
         composer = _loc1_.getMessage("mg_mix23");
         if(composer == undefined)
         {
            composer = "Mix Master Scratch";
         }
         myTitle = _loc1_.getMessage("mg_mix18");
         if(myTitle == undefined)
         {
            myTitle = "Terrapinia";
         }
         scoreRequired = 0;
         songInfoText2 = _loc1_.getMessage("mg_mix13");
         if(songInfoText2 == undefined)
         {
            songInfoText2 = "A dance of celebration!";
         }
         beatRate = 504;
         songOffset = 300;
         endRest = 7500;
         switch(skillLevel)
         {
            case 0:
               beat0Likleyhood = new Array(0, 0, 0, 0, 0);
               beat1Likleyhood = new Array(9, 0, 0, 0, 0);
               break;
            case 1:
               beat0Likleyhood = new Array(5, 0, 0, 0, 0);
               beat1Likleyhood = new Array(8, 0, 0, 0, 0);
               break;
            case 2:
               beat0Likleyhood = new Array(5, 0, 0, 0, 0);
               beat1Likleyhood = new Array(9, 3, 0, 0, 0);
               break;
            case 3:
               beat0Likleyhood = new Array(7, 2, 0, 0, 0);
               beat1Likleyhood = new Array(10, 4, 0, 0, 0);
               break;
            case 4:
               beat0Likleyhood = new Array(9, 5, 0, 0, 0);
               beat1Likleyhood = new Array(10, 7, 0, 0, 0);
               break;
         }
         return;
   }
   return;
}
function saveAndLoad()
{
   if(userVars.data.highestChallengeScore == undefined)
   {
      createNewUser();
   }
   else
   {
      loadUserData();
   }
}
function init()
{
   blnChooseKeys = false;
   if(level < 0)
   {
      level = numSongs - 1;
   }
   level %= numSongs;
   trace(level);
   loadMusic(level);
   if(level > 5)
   {
      level == 5;
   }
   songSelector.hideyMask._visible = false;
   songInfo.lockMov._visible = false;
   songInfo.toUnlockText.text = songInfoText2;
   txtSongSummery = songInfoText2;
   songSelector.songChooser.text = myTitle;
   songSelector.composerText.text = "By: " + composer;
   songSelector.highScoreText.text = highScores[0][level];
}
function createNewUser()
{
   highScores = new Array();
   for(countX = 0; countX < skillLevelNames.length; countX++)
   {
      highScores[countX] = new Array();
      for(count = 0; count < numSongs; count++)
      {
         highScores[countX][count] = 0;
      }
   }
   userVars.data.highScores = highScores;
   userVars.data.higestMaxCombos = 0;
   highestChallengeScore = new Array(0, 0, 0, 0, 0);
   userVars.data.highestChallengeScore = highestChallengeScore;
   userVars.data.userVars.flush();
   gotoAndStop("SongSelectFrame");
}
function saveUserData()
{
   userVars.data.highScores = highScores;
   userVars.data.higestMaxCombos = higestMaxCombos;
   userVars.data.highestChallengeScore = highestChallengeScore;
   userVars.data.unlockedLevels = unlockedLevels;
   userVars.data.clearedLevels = clearedLevels;
   userVars.data.userVars.flush();
}
function loadUserData()
{
   highScores = userVars.data.highScores;
   higestMaxCombos = userVars.data.higestMaxCombos;
   highestChallengeScore = userVars.data.highestChallengeScore;
   unlockedLevels = userVars.data.unlockedLevels;
   clearedLevels = userVars.data.clearedLevels;
}
function startGame()
{
   createGameBoard();
   setupBoard();
   newRoundMessage.gotoAndPlay(2);
}
function startNewRoundPt1()
{
   blnGameOn = false;
   initVars();
   loadMusic(level);
   loadTheSong(songName);
}
function startNewRoundPt2()
{
   test5.text = "loading song" + soundClip;
   gameField._x = gameFieldStartX;
   gameField._y = gameFieldStartY;
   targetY = targetYHolder;
   removingY = targetY + 30;
   topOfPlayField = targetY - beatRate * previewBeats / 1000 * movementSpeed;
   soundClip.start();
   soundClip.setVolume(100);
   blnGameOn = true;
}
function initVars()
{
   pointsPerLevel = 0;
   numBeat1 = 0;
   numBeat2 = 0;
   numBeat3 = 0;
   numBeat4 = 0;
   numBeat5 = 0;
   numSkillSuccess = new Array(0, 0, 0, 0, 0, 0);
   maxCombos = 0;
   currentCombos = 0;
   timeToNextBeat = 0;
   targetY = targetYHolder;
   removingY = targetY + 100;
   attachingTime = 0;
   currentMusicPosition = 0;
   newMusicPosition = 0;
   currentHalfBeat = 0;
}
function loadTheSong(musicName)
{
   soundClip = new Sound(gameSoundClip);
   soundClip.onLoad = function()
   {
      newRoundMessage.gotoAndPlay(5);
      startNewRoundPt2();
   };
   soundClip.onSoundComplete = function()
   {
      doNextLevel();
   };
   soundClip.loadSound("Music/" + musicName, false);
}
function createGameBoard()
{
}
function setupBoard()
{
   for(countST = 0; countST < numStacks; countST++)
   {
      var beatName = "beatStop" + countST;
      topBar.attachMovie("beat", beatName, 5 + countST);
      eval("topBar." + beatName)._y = 22;
      eval("topBar." + beatName)._x = gameFieldStartX + eval("beat" + (1 + countST) + "OffsetX") + 30;
      eval("topBar." + beatName).gotoAndStop(6);
   }
   gameField.setMask(myMask);
}
function addToRandomRows(numR)
{
   var validRows = new Array(1, 2, 3, 4, 5);
   if(numR > 1 || waitCounter == undefined)
   {
      waitCounter = 0;
   }
   else
   {
      waitCounter += 1;
   }
   trace(waitCounter);
   if(waitCounter > 6)
   {
      gameBkg.skratchMc.play();
      waitCounter = 0;
   }
   for(countR = 0; countR < numR; countR++)
   {
      var theRowH = random(validRows.length);
      var theRow = validRows[theRowH];
      validRows.splice(theRowH, 1);
      var beatName = "beat" + theRow + "" + eval("numBeat" + theRow);
      set("numBeat" + theRow, eval("numBeat" + theRow) + 1);
      gameField.attachMovie("beat", beatName, eval("numBeat" + theRow) + 2000 * theRow);
      eval("gameField." + beatName).gotoAndStop(random(5) + 1);
      eval("gameField." + beatName)._y = topOfPlayField;
      eval("gameField." + beatName)._x = eval("beat" + theRow + "OffsetX");
      eval("gameField." + beatName).val = soundClip.position + songOffset + previewBeats * beatRate;
      eval("beatStack" + theRow).push(eval("gameField." + beatName));
   }
}
function doButtonPressed(myCountX, myCountY)
{
   if(blnGameOn)
   {
   }
}
function takeLife()
{
   lives--;
   if(lives < 0)
   {
      gameOver();
   }
}
function doNextLevel()
{
   blnGameOn = false;
   removeClips();
   if(higestMaxCombos > maxCombos)
   {
      maxCombos = higestMaxCombos;
      saveUserData();
   }
   if(pointsPerLevel > highScores[0][level])
   {
      highScores[0][level] = pointsPerLevel;
      saveUserData();
   }
   gotoAndPlay("gameOverFrame");
}
function gameOver()
{
   removeClips();
   gotoAndPlay("EndGameFrame");
}
function removeClips()
{
   gameField.removeMovieClip();
}
function initKeyChooser()
{
   if(numChosenKeys == 5)
   {
      topBar2.removeMovieClip();
      gotoAndPlay("PlayGameFrame");
   }
   else
   {
      numChosenKeys++;
      theMover = eval("keyChooser" + numChosenKeys);
   }
}
function pressKeyChooser(theKey)
{
   var _loc1_ = theKey;
   if(chosenKey1 == _loc1_ || chosenKey2 == _loc1_ || chosenKey3 == _loc1_ || chosenKey4 == _loc1_ || chosenKey5 == _loc1_)
   {
      return undefined;
   }
   set("chosenKey" + numChosenKeys, _loc1_);
   theMover._visible = false;
   initKeyChooser();
}
function pressKey(theKey)
{
   if(theKey == chosenKey1)
   {
      count = 1;
   }
   else if(theKey == chosenKey2)
   {
      count = 2;
   }
   else if(theKey == chosenKey3)
   {
      count = 3;
   }
   else if(theKey == chosenKey4)
   {
      count = 4;
   }
   else if(theKey == chosenKey5)
   {
      count = 5;
   }
   var testArray = new Array();
   var conclusion = 0;
   testArray = eval("beatStack" + count);
   if(testArray[0].val < soundClip.position + songOffset + skillPerfect && testArray[0].val > soundClip.position + songOffset - skillPerfect)
   {
      conclusion = 5;
   }
   else if(testArray[0].val < soundClip.position + songOffset + skillGreat && testArray[0].val > soundClip.position + songOffset - skillGreat)
   {
      conclusion = 4;
   }
   else if(testArray[0].val < soundClip.position + songOffset + skillGood && testArray[0].val > soundClip.position + songOffset - skillGood)
   {
      conclusion = 3;
   }
   else if(testArray[0].val < soundClip.position + songOffset + skillFair && testArray[0].val > soundClip.position + songOffset - skillFair)
   {
      conclusion = 2;
   }
   else if(testArray[0].val < soundClip.position + songOffset + skillPoor && testArray[0].val > soundClip.position + songOffset - skillPoor)
   {
      conclusion = 1;
   }
   else
   {
      conclusion = 0;
   }
   gameBkg.lazer.play();
   doSuccess(conclusion, count);
   testArray[0].removeMovieClip();
   testArray.shift();
}
function runSpots()
{
   gameBkg.leftSpeaker.gotoAndPlay(2);
   gameBkg.rightSpeaker.gotoAndPlay(2);
   for(n = 0; n < 3; n++)
   {
      var i = random(12);
      eval("gameBkg.eq2.ek.snythisis.snythMC.snyth" + i).gotoAndPlay(2);
   }
}
function doSuccess(skillValue, column)
{
   eval("testStack" + column).text = skillNames[skillValue];
   skillPresentor.skillPresent.gotoAndStop(skillNames[skillValue] + "Frame");
   skillPresentor._alpha = 100;
   if(skillValue > 3)
   {
      if(++currentCombos > maxCombos)
      {
         maxCombos = currentCombos;
      }
      if(topBar.powerBar.powerBarMask._x < -40)
      {
         topBar.powerBar.powerBarMask._x++;
      }
   }
   else
   {
      currentCombos = 0;
      if(topBar.powerBar.powerBarMask._x > -271)
      {
         topBar.powerBar.powerBarMask._x -= 3;
      }
   }
   numSkillSuccess[skillValue]++;
   eval(skillNames[skillValue] + "Text").text = numSkillSuccess[skillValue];
   points += skillValue * 5 + currentCombos;
   pointsPerLevel += skillValue * 5 + currentCombos;
}
_parent.gameStart();
stop();
_quality = "HIGH";
var gameWidth = 800;
var gameHeight = 600;
var frameRate = 15;
var blnStartGame = false;
var blnGameOver = false;
var blnGameOn = false;
var blnChallenge = false;
var blnChooseKeys = false;
var timer = 4500;
var tickTime = 60;
var fallingSpeed = 0.2;
var level = 0;
var points = 0;
var pointsPerLevel = 0;
var higestMaxCombos = 0;
var maxCombos = 0;
var currentCombos = 0;
var skillLevel = 0;
var skillLevelNames = new Array("Normal", "Hard", "Crazy", "Freestyle", "Nightmare");
var unlockCost = new Array();
unlockCost[0] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0);
unlockCost[1] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0);
unlockCost[2] = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0);
var highScores = new Array();
highScores[0] = new Array();
highScores[1] = new Array();
highScores[2] = new Array();
var highestChallengeScore = new Array(0, 0, 0);
var unlockedLevels = new Array(0, 0, 0, 0, 0);
var clearedLevels = 10;
var numStacks = 5;
var beatStack1 = new Array();
var beatStack2 = new Array();
var beatStack3 = new Array();
var beatStack4 = new Array();
var beatStack5 = new Array();
var numBeat1 = 0;
var numBeat2 = 0;
var numBeat3 = 0;
var numBeat4 = 0;
var numBeat5 = 0;
var timeToNextBeat = 0;
var gameFieldStartX = 215;
var gameFieldStartY = 0;
var beat1OffsetX = 50;
var beat2OffsetX = 100;
var beat3OffsetX = 150;
var beat4OffsetX = 200;
var beat5OffsetX = 250;
var currentHalfBeat = 0;
var beat0Likleyhood = new Array();
var beat1Likleyhood = new Array();
var previewBeats = 5;
var movementSpeed = 100;
var targetY = 445;
var targetYHolder = 485;
var removingY = 100;
var topOfPlayField = 210;
var attachingTime = 0;
var currentMusicPosition = 0;
var newMusicPosition = 0;
var skillPerfect = 65;
var skillGreat = 130;
var skillGood = 205;
var skillFair = 250;
var skillPoor = 295;
var skillNames = new Array("Miss", "Poor", "Almost", "Good", "Great", "Perfect");
var numSkillSuccess = new Array(0, 0, 0, 0, 0, 0);
var numSongs = 5;
var songName = "";
var beatRate = 0;
var endRest = 0;
var songOffset = 0;
var userVars = SharedObject.getLocal("DancingQueen_user_vars");
var theMover;
var numChosenKeys = 0;
var chosenKey1 = 88;
var chosenKey2 = 99;
var chosenKey3 = 32;
var chosenKey4 = 110;
var chosenKey5 = 109;
soundMC.createEmptyMovieClip("buttonSound");
sndBtn = new Sound(this);
sndBtn.setVolume(100);
sndBtn.attachSound("btnSound");
soundMC.createEmptyMovieClip("wrongSound");
sndWrong = new Sound(this);
sndWrong.attachSound("wrongSound");
sndWrong.setVolume(100);
sndMouseover = new Sound();
sndMouseover.createEmptyMovieClip("mouseSound");
sndMouseover = new Sound(this);
sndMouseover.attachSound("mouseoverSound");
sndMouseover.setVolume(100);
sndIntro.setVolume(30);
onEnterFrame = function()
{
   if(timer >= 0)
   {
      clock.text = Math.floor(timer / 60);
      clock.text += ":";
      var newText = String(Math.floor(timer % 60));
      if(newText.length == 1)
      {
         newText = "0" + newText;
      }
      clock.text += newText;
   }
   else if(blnGameOn)
   {
      gameOver();
   }
   if(blnGameOn)
   {
      timer -= 1 / _root.frameRate;
      if(skillPresentor._alpha > 1)
      {
         skillPresentor._alpha -= 4;
      }
      newMusicPosition = soundClip.position + songOffset;
      var timeStep = newMusicPosition - currentMusicPosition;
      gameField._y += timeStep / 1000 * movementSpeed;
      topOfPlayField -= timeStep / 1000 * movementSpeed;
      targetY -= timeStep / 1000 * movementSpeed;
      removingY -= timeStep / 1000 * movementSpeed;
      currentMusicPosition = newMusicPosition;
      if((soundClip.position + songOffset) % beatRate / 2 < 45)
      {
         runSpots();
      }
      if(topOfPlayField / movementSpeed * 1000 * -1 < soundClip.duration - endRest)
      {
         timeToNextBeat += timeStep;
         if(timeToNextBeat > beatRate)
         {
            timeToNextBeat -= beatRate;
            var numRandRows = 0;
            var arrayHolder = eval("beat" + currentHalfBeat + "Likleyhood");
            for(count = 0; count < numStacks; count++)
            {
               if(random(10) < arrayHolder[count])
               {
                  numRandRows++;
               }
               else
               {
                  break;
               }
            }
            addToRandomRows(numRandRows);
            currentHalfBeat = (currentHalfBeat + 1) % 2;
         }
      }
      for(count = 1; count <= numStacks; count++)
      {
         var testArray = new Array();
         testArray = eval("beatStack" + count);
         if(testArray[0]._y > removingY && testArray.length > 0)
         {
            doSuccess(0, count);
            testArray[0].removeMovieClip();
            testArray.shift();
         }
      }
      sposition.text = soundClip.position;
      sduration.text = soundClip.duration;
   }
   if(blnChooseKeys && blnGameOn == false)
   {
      if(theMover._y < targetY)
      {
         theMover._y += 3;
      }
      else
      {
         theMover._y = targetY;
      }
   }
};
