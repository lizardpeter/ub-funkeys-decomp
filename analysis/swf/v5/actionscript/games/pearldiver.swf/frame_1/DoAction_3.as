function gamePause(flag)
{
   if(flag == true)
   {
      blnGameOnCall = false;
   }
   else
   {
      blnGameOnCall = true;
   }
}
function init()
{
   loadPuzzleValues();
   lives = 2;
   points = 0;
   level = 0;
   newTreaterClock = 0;
   g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
   storedSeed = g_numRandomSeed;
}
function startNewRound()
{
   if(points > highestPoints)
   {
      highestPoints = points;
      saveUserData();
   }
   trace("rift array :" + riftsArray);
   levelThing.gotoAndStop(1 + level);
   blnGameOn = false;
   removeClips();
   decodeLevel(level);
   if(storedSeed == null)
   {
      storedSeed = g_numRandomSeed;
   }
   else
   {
      g_numRandomSeed = storedSeed;
   }
   createGameBoard();
   setupBoard();
   blnGameOn = true;
   setLivesCounter();
}
function continueGame()
{
   blnGameOn = false;
   removeClips();
   createGameBoard();
   setupBoard();
   blnGameOn = true;
   setLivesCounter();
}
function loadPuzzleValues()
{
   convertXMLFromString();
   count = 0;
   while(count < puzzle_XML.firstChild.childNodes[0].childNodes.length)
   {
      levelArray[count] = puzzle_XML.firstChild.childNodes[0].childNodes[count];
      count++;
   }
   count = 0;
   while(count < puzzle_XML.firstChild.childNodes[1].childNodes.length)
   {
      pathsArray[count] = puzzle_XML.firstChild.childNodes[1].childNodes[count].attributes.pathway.split(",");
      count++;
   }
}
function decodeLevel(theNum)
{
   targetTreaters = Number(levelArray[theNum].attributes.targetTreaters);
   percentTreaters = Number(levelArray[theNum].attributes.percentTreaters);
   percentBusters = Number(levelArray[theNum].attributes.percentBusters);
   percentRifts = Number(levelArray[theNum].attributes.percentRifts);
   riftPull = Number(levelArray[theNum].attributes.riftPull);
   treaterPoints = Number(levelArray[theNum].attributes.treaterPoints);
   backgroundNum = Number(levelArray[theNum].attributes.backgroundNum);
   timer = Number(levelArray[theNum].attributes.timer);
   pearlVar = Number(levelArray[theNum + 1].attributes.targetTreaters);
}
function decodePaths()
{
}
function createGameBoard()
{
   countX = 0;
   while(countX < numColumns)
   {
      backgroundArray[countX] = new Array(numRows);
      countY = 0;
      while(countY < numRows)
      {
         backgroundArray[countX][countY] = 0;
         countY++;
      }
      countX++;
   }
   attachGhost();
}
function setupBoard()
{
}
function attachGhost()
{
   gameField.attachMovie("ghost","ghost",100000);
   gameField.ghost.X = gameField.ghost._x = 400;
   gameField.ghost.Y = gameField.ghost._y = 300;
   gameField.ghost._xscale = scaler;
   gameField.ghost._yscale = scaler;
   gameField.ghost.locX = Math.round(gameField.ghost.X / cellWidth);
   gameField.ghost.locY = Math.round(gameField.ghost.Y / cellHeight);
   gameField.ghost.myNum = 1;
}
function attachRift()
{
   newRiftClock = 0;
   myName = "rift" + totalRifts;
   gameField.attachMovie("rift",myName,totalRifts + 10000);
   myName = eval("gameField." + myName);
   myName.X = myName._x = g_fGetRandomValue(gameWidth);
   myName.Y = myName._y = g_fGetRandomValue(gameHeight);
   myName.locX = Math.round(myName.X / cellWidth);
   myName.locY = Math.round(myName.Y / cellHeight);
   myName.sizeX = 0;
   myName.sizeY = 0;
   myName.newSizeX = 0;
   myName.newSizeY = 0;
   myName.myNum = totalRifts;
   riftsArray[totalRifts] = myName;
   Whirlpool.start();
   totalRifts++;
}
function attachTreater()
{
   newTreaterClock = 0;
   n = g_fGetRandomValue(100);
   myName = "treater" + (totalTreaters + treaterDepth);
   if(n < percentBusters)
   {
      var randomNum = random(2);
      if(randomNum == 1)
      {
         gameField.attachMovie("buster",myName,totalTreaters + treaterDepth);
      }
      else
      {
         gameField.attachMovie("clawMC",myName,totalTreaters + treaterDepth);
      }
   }
   else if(level > 0 and n < 5)
   {
      gameField.attachMovie("speedFish",myName,totalTreaters + treaterDepth);
      eval("gameField." + myName).speedBonus = true;
      eval("gameField." + myName).timeBonus = false;
      eval("gameField." + myName).immunityBonus = false;
   }
   else if(level > 0 and n < 8)
   {
      gameField.attachMovie("timeFish",myName,totalTreaters + treaterDepth);
      eval("gameField." + myName).timeBonus = true;
      eval("gameField." + myName).speedBonus = false;
      eval("gameField." + myName).immunityBonus = false;
   }
   else if(level > 0 and n < 12)
   {
      gameField.attachMovie("immunityFish",myName,totalTreaters + treaterDepth);
      eval("gameField." + myName).immunityBonus = true;
      eval("gameField." + myName).timeBonus = false;
      eval("gameField." + myName).speedBonus = false;
   }
   else if(n < 33)
   {
      gameField.attachMovie("treater",myName,totalTreaters + treaterDepth);
      eval("gameField." + myName).timeBonus = false;
      eval("gameField." + myName).speedBonus = false;
      eval("gameField." + myName).immunityBonus = false;
   }
   else if(n < 66)
   {
      gameField.attachMovie("regtreater",myName,totalTreaters + treaterDepth);
      eval("gameField." + myName).timeBonus = false;
      eval("gameField." + myName).speedBonus = false;
      eval("gameField." + myName).immunityBonus = false;
   }
   else
   {
      gameField.attachMovie("fasttreater",myName,totalTreaters + treaterDepth);
      eval("gameField." + myName).timeBonus = false;
      eval("gameField." + myName).speedBonus = false;
      eval("gameField." + myName).immunityBonus = false;
   }
   myName = eval("gameField." + myName);
   if(n < percentBusters)
   {
      myName.isBuster = true;
      myName.speedBonus = false;
      myName.timeBonus = false;
      myName.immunityBonus = false;
   }
   else
   {
      myName.isBuster = false;
   }
   myPathNum = g_fGetRandomValue(pathsArray.length);
   myName.X = myName._x = pathsArray[myPathNum][0];
   myName.Y = myName._y = pathsArray[myPathNum][1];
   myName._xscale = scaler;
   if(myName.X >= gameWidth)
   {
      myName.interTreater._xscale = -90;
   }
   myName._yscale = scaler;
   myName.locX = Math.round(myName.X / cellWidth);
   myName.locY = Math.round(myName.Y / cellHeight);
   myName.sizeX = 5;
   myName.sizeY = 5;
   myName.newSizeX = 5;
   myName.newSizeY = 5;
   myName.myPath = pathsArray[myPathNum].slice(2);
   myName.myNum = totalTreaters + treaterDepth;
   myName.onStep = -1;
   myName.points = 0;
   myName.steps = 0;
   myName.scareModifier = 1 + level * 0.1;
   myName.stepSpeed = 0.2 + 0.02 * g_fGetRandomValue(10);
   applyNewMotion(myName);
   treatersArray[totalTreaters] = myName;
   totalTreaters++;
}
function attachTreat(whatTreat, whereX, whereY)
{
   if(whereX < -5 or whereX > 805 or whereY < -5 or whereY > 605)
   {
      return undefined;
   }
   myName = "treat" + (totalTreats + treatDepth);
   gameField.attachMovie("treat" + whatTreat,myName,totalTreats + treatDepth);
   myName = eval("gameField." + myName);
   myName.X = myName._x = whereX;
   myName.Y = myName._y = whereY;
   myName.locX = Math.round(myName.X / cellWidth);
   myName.locY = Math.round(myName.Y / cellHeight);
   myName.sizeX = 5;
   myName.sizeY = 5;
   myName.myNum = totalTreats;
   treatsArray[totalTreats] = myName;
   totalTreats++;
}
function moveRifts()
{
   if(totalRifts - deadRifts < maxRifts)
   {
      newRiftClock += percentRifts;
      if(g_fGetRandomValue(1000) < newRiftClock)
      {
         if(totalRifts == deadRifts)
         {
            vortex.start(0,99);
         }
         attachRift();
      }
   }
   riftPullX = 0;
   riftPullY = 0;
   riftPullHolder = 0;
   countR = deadRifts;
   while(countR <= totalRifts)
   {
      riftHolder = riftsArray[countR];
      riftHolder.nextFrame();
      myDistX = riftHolder.X - gameField.ghost._x;
      myDistY = riftHolder.Y - gameField.ghost._y;
      myBound = Math.sqrt(riftPull) / (riftHolder.spread + 0.00001);
      if(myDistX < myBound && myDistX > - myBound)
      {
         riftPullHolder += - Math.pow(myDistX * riftHolder.spread,2) + riftPull;
      }
      if(myDistY < myBound && myDistY > - myBound)
      {
         riftPullHolder += - Math.pow(myDistY * riftHolder.spread,2) + riftPull;
      }
      if(riftPullHolder > 0)
      {
         if(myDistX > 10)
         {
            riftPullX += riftPullHolder;
         }
         else if(myDistX < -10)
         {
            riftPullX -= riftPullHolder;
         }
         if(myDistY > 10)
         {
            riftPullY += riftPullHolder;
         }
         else if(myDistY < -10)
         {
            riftPullY -= riftPullHolder;
         }
      }
      if(riftHolder.newSizeX != riftHolder.sizeX || riftHolder.newSizeY != riftHolder.sizeY)
      {
         if(riftHolder.sizeX != undefined && riftHolder.sizeY != undefined)
         {
            countX = riftHolder.locX - riftHolder.sizeX;
            while(countX <= riftHolder.locX + riftHolder.sizeX)
            {
               countY = riftHolder.locY - riftHolder.sizeY;
               while(countY <= riftHolder.locY + riftHolder.sizeY)
               {
                  backgroundArray[countX][countY] = 0;
                  countY++;
               }
               countX++;
            }
            riftHolder.sizeX = riftHolder.newSizeX;
            riftHolder.sizeY = riftHolder.newSizeY;
            countX = riftHolder.locX - riftHolder.sizeX;
            while(countX <= riftHolder.locX + riftHolder.sizeX)
            {
               countY = riftHolder.locY - riftHolder.sizeY;
               while(countY <= riftHolder.locY + riftHolder.sizeY)
               {
                  backgroundArray[countX][countY] = riftHolder.myNum;
                  countY++;
               }
               countX++;
            }
         }
      }
      if(riftHolder.killMe)
      {
         riftHolder.removeMovieClip();
         deadRifts++;
         if(totalRifts == deadRifts)
         {
            vortex.stop();
         }
      }
      countR++;
   }
}
function applyNewMotion(obj)
{
   obj.onStep = obj.onStep + 1;
   if(obj.myPath[obj.onStep] == undefined)
   {
      killTreater(obj);
   }
   pathDef = obj.myPath[obj.onStep].split(":");
   obj.vX = Number(pathDef[0]);
   obj.vY = Number(pathDef[1]);
   obj.walkTill = Number(pathDef[2]);
}
function killTreater(obj)
{
   obj.removeMovieClip();
   deadTreaters++;
}
function moveTreaters()
{
   if(totalTreaters - deadTreaters < maxTreaters)
   {
      newTreaterClock += percentTreaters;
      if(g_fGetRandomValue(1000) < newTreaterClock)
      {
         attachTreater();
      }
   }
   countT = 0;
   while(countT < totalTreaters)
   {
      treatHolder = treatersArray[countT];
      treatHolder.steps += treatHolder.stepSpeed;
      if(treatHolder.interTreater._currentframe < 77)
      {
         moveObjectTo(treatHolder,treatHolder.vX * treatHolder.scareModifier * 3,treatHolder.vY * treatHolder.scareModifier * 3);
      }
      if(treatHolder._x > rightEdge)
      {
         killTreater(treatHolder);
      }
      else if(treatHolder._x < leftEdge)
      {
         killTreater(treatHolder);
      }
      else if(treatHolder._y > bottomEdge)
      {
         killTreater(treatHolder);
      }
      else if(treatHolder._y < topEdge)
      {
         killTreater(treatHolder);
      }
      else if(treatHolder.steps > treatHolder.walkTill)
      {
         applyNewMotion(treatHolder);
      }
      countT++;
   }
}
function scareTreater(num)
{
   myDude = eval("gameField.treater" + num);
   if(myDude.interTreater._currentframe < 25)
   {
      myDude.interTreater.gotoAndPlay("scaredFrame");
      if(myDude.isBuster)
      {
         if(myDude.interTreater._currentframe < 7)
         {
            trace("DEATH BY CLAW");
            blnGameOn = false;
            gameField.ghost.gotoAndPlay("dieFrame");
         }
         else
         {
            trace("Octopus got you");
            blnGameOn = false;
            gameField.ghost.gotoAndPlay("dieFrame");
         }
      }
      else if(myDude.speedBonus)
      {
         bonus.start();
         trace("scaring speed fish");
         bonusIs = "speed";
         bonusTime = 150;
         gameField.ghost.bonus.gotoAndStop(bonusIs + "Frame");
      }
      else if(myDude.timeBonus)
      {
         bonus.start();
         trace("scaring time fish");
         bonusIs = "timeStop";
         gameField.ghost.bonus.gotoAndStop(bonusIs + "Frame");
         bonusTime = 150;
      }
      else if(myDude.immunityBonus)
      {
         bonus.start();
         trace("scaring immunity fish");
         bonusIs = "immunity";
         bonusTime = 150;
         gameField.ghost.bonus.gotoAndStop(bonusIs + "Frame");
      }
      else
      {
         deathByOctopus = false;
         deathByClaw = false;
      }
   }
   if(gameField.ghost.charDown._currentframe < 17)
   {
      gameField.ghost.charDown.gotoAndPlay("scared");
      ghostMoan2.stop();
      ghostMoan2.start();
   }
   else if(gameField.ghost.charLeft._currentframe < 17)
   {
      gameField.ghost.charLeft.gotoAndPlay("scared");
      ghostMoan2.stop();
      ghostMoan2.start();
   }
   else if(gameField.ghost.charRight._currentframe < 17)
   {
      gameField.ghost.charRight.gotoAndPlay("scared");
      ghostMoan2.stop();
      ghostMoan2.start();
   }
   if(myDude.isBuster == false)
   {
      myDude.scareModifier += 0.02;
      if(myDude.scareModifier > 2 && myDude.interTreater._currentframe < 77)
      {
         countX = myDude.locX - myDude.sizeX;
         while(countX <= myDude.locX + myDude.sizeX)
         {
            countY = myDude.locY - myDude.sizeY;
            while(countY <= myDude.locY + myDude.sizeY)
            {
               backgroundArray[countX][countY] = 0;
               countY++;
            }
            countX++;
         }
         myDude.newSizeX = 0;
         myDude.newSizeY = 0;
         superScareSound.start();
         var newBonus = random(level) + 1;
         if(newBonus >= 2)
         {
            if(newBonus < 3)
            {
            }
         }
      }
      points += treaterPoints;
      myDude.points += treaterPoints;
      myDude.pointsDisplay.gotoAndPlay(2);
   }
}
function showHelpText()
{
   HelpTest = "press";
   _parent.showHelp();
}
function tryPickup()
{
   countP = 0;
   while(countP <= totalTreats)
   {
      if(treatsArray[countP] != undefined)
      {
         if(treatsArray[countP].hitTest(gameField.ghost))
         {
            treatsArray[countP].removeMovieClip();
            targetTreaters--;
            PickupPearl.start();
            if(targetTreaters <= 0)
            {
               blnGameOn = false;
               level++;
               newPoints = Math.floor(timer) * treaterPoints * frameRate;
               points += newPoints;
               blnBtnDown = false;
               gameField.ghost.gotoAndStop(1);
               if(level > 11)
               {
                  displayMsg(txtVictory,70,"_parent.doGameOver");
               }
               else
               {
                  pearlVar = String(pearlVar);
                  txtInfoLevel1 = _parent.getMessage("mg_diver3",[pearlVar]);
                  if(txtInfoLevel1 == undefined)
                  {
                     txtInfoLevel1 = "Collect " + pearlVar + " pearls to continue";
                  }
                  displayMsg(txtTimeBonus + ": " + newPoints + "\n" + txtInfoLevel1,70,"_parent.startNewRound");
                  pearlVar = Number(pearlVar);
               }
            }
            break;
         }
      }
      countP++;
   }
}
function moveObjectTo(obj, toX, toY)
{
   if(obj.sizeX != undefined && obj.sizeY != undefined)
   {
      countX = obj.locX - obj.sizeX;
      while(countX <= obj.locX + obj.sizeX)
      {
         countY = obj.locY - obj.sizeY;
         while(countY <= obj.locY + obj.sizeY)
         {
            backgroundArray[countX][countY] = 0;
            countY++;
         }
         countX++;
      }
      obj.sizeX = obj.newSizeX;
      obj.sizeY = obj.newSizeY;
      obj.X = obj._x += toX;
      obj.Y = obj._y += toY;
      obj.locX = Math.round(obj.X / cellWidth);
      obj.locY = Math.round(obj.Y / cellHeight);
      countX = obj.locX - obj.sizeX;
      while(countX <= obj.locX + obj.sizeX)
      {
         countY = obj.locY - obj.sizeY;
         while(countY <= obj.locY + obj.sizeY)
         {
            backgroundArray[countX][countY] = obj.myNum;
            countY++;
         }
         countX++;
      }
   }
}
function moveGhost()
{
   if(bonusIs == "speed")
   {
      moveGhostTo(gameField.ghost,(_xmouse - gameField.ghost._x) / (moveSpeed - 3) + riftPullX,(_ymouse - gameField.ghost._y) / (moveSpeed - 3) + riftPullY);
   }
   else if(bonusIs == "immunity")
   {
      moveGhostTo(gameField.ghost,(_xmouse - gameField.ghost._x) / moveSpeed,(_ymouse - gameField.ghost._y) / moveSpeed);
   }
   else
   {
      moveGhostTo(gameField.ghost,(_xmouse - gameField.ghost._x) / moveSpeed + riftPullX,(_ymouse - gameField.ghost._y) / moveSpeed + riftPullY);
   }
   var _loc1_;
   if(backgroundArray[gameField.ghost.locX][gameField.ghost.locY] > 0 && backgroundArray[gameField.ghost.locX][gameField.ghost.locY] < treatDepth)
   {
      if(gameField.ghost.bonus._currentframe != 4)
      {
         _loc1_ = false;
         w = 0;
         while(w < riftsArray.length)
         {
            trace("is this one tryint to kill me?" + riftsArray[w]);
            if(riftsArray[w].hitTest(gameField.ghost._x,gameField.ghost._y,false))
            {
               trace("ghost Die!");
               blnGameOn = false;
               gameField.ghost.gotoAndPlay("dieFrame");
               break;
            }
            w++;
         }
      }
   }
   else if(blnBtnDown)
   {
      if(gameField.ghost._currentframe < 12)
      {
         gameField.ghost.gotoAndPlay("pickupFrame");
      }
   }
   else if(backgroundArray[gameField.ghost.locX][gameField.ghost.locY] >= treaterDepth)
   {
      scareTreater(backgroundArray[gameField.ghost.locX][gameField.ghost.locY]);
   }
}
function moveGhostTo(obj, toX, toY)
{
   if(blnBtnDown == false)
   {
      if(toX > 1)
      {
         obj.gotoAndStop("rightFrame");
      }
      else if(toX < -1)
      {
         obj.gotoAndStop("leftFrame");
      }
      else
      {
         obj.gotoAndStop("downFrame");
      }
   }
   obj.X = obj._x += toX;
   obj.Y = obj._y += toY;
   obj.locX = Math.round(obj.X / cellWidth);
   obj.locY = Math.round(obj.Y / cellHeight);
}
function regBonus()
{
   if(bonusTime > 0)
   {
      bonusTime--;
      if(bonusTime <= 0)
      {
         bonusIs = "none";
         gameField.ghost.bonus.gotoAndStop(bonusIs + "Frame");
      }
   }
}
function gameOver()
{
   bubbles.stop();
   _parent.setScore(points);
   _parent.gameOver(points);
   timeWarningSound.stop();
   saveUserData();
   blnGameOn = false;
   removeClips();
}
function doGameOver()
{
   bubbles.stop();
   _parent.setScore(points);
   _parent.gameOver(points);
}
function loseLife()
{
   lives--;
   setLivesCounter();
   if(lives < 0)
   {
      doGameOver();
   }
   else
   {
      continueGame();
   }
}
function removeClips()
{
   gameField.ghost.removeMovieClip();
   countR = 0;
   while(countR <= totalRifts)
   {
      riftsArray[countR].newSizeX = 0;
      riftsArray[countR].newSizeY = 0;
      riftsArray[countR].spread = 0;
      riftsArray[countR].removeMovieClip();
      countR++;
   }
   deadRifts = 1;
   totalRifts = 1;
   countT = 0;
   while(countT < totalTreaters)
   {
      treatersArray[countT].myPath = new Array();
      treatersArray[countT].removeMovieClip();
      countT++;
   }
   countT = 0;
   while(countT < totalTreats)
   {
      treatsArray[countT].removeMovieClip();
      countT++;
   }
   riftsArray = new Array();
   backgroundArray = new Array();
   deadTreaters = 0;
   totalTreaters = 0;
   bonusIs = "none";
   bonusTime = 0;
}
function playAgain()
{
   gotoAndStop("startFrame");
   play();
}
function pauseMessageOk()
{
   pauseMessage._x = -500;
   pauseMessage.gotoAndStop(1);
   blnGameOn = true;
   okButtonAction = btnActionHolder;
}
function startButton()
{
   gotoAndStop("loadingFrame");
   play();
}
function createNewUser()
{
   userVars.data.points = highestPoints;
   userVars.data.userVars.flush();
   saveAndLoad();
}
function saveUserData()
{
   userVars.data.points = highestPoints;
   userVars.data.userVars.flush();
}
function loadUserData()
{
   highestPoints = Number(userVars.data.points);
}
function setLivesCounter()
{
   countLC = 0;
   while(countLC < 3)
   {
      if(lives >= countLC)
      {
         eval("livesCounter" + countLC)._visible = true;
      }
      else
      {
         eval("livesCounter" + countLC)._visible = false;
      }
      countLC++;
   }
}
