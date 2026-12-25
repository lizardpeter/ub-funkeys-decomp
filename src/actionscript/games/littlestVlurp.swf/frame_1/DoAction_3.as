function init()
{
   lives = 2;
   setLifeStyle();
   numExtraLives = 0;
   points = 0;
   timer = 60;
}
function startNewRound()
{
   if(points > highestPoints)
   {
      highestPoints = points;
   }
   if(level > highestLevel)
   {
      highestLevel = level;
   }
   trace("LEVEL: " + level);
   okButtonAction = null;
   saveUserData();
   numMoves = 0;
   numPointMoves = 0;
   blnGameOn = false;
   removeClips();
   decodeLevel(level);
   timer = levelTime;
   if(saveLevelsArray[level] == 0)
   {
      g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
      saveLevelsArray[level] = g_numRandomSeed;
   }
   else
   {
      g_numRandomSeed = saveLevelsArray[level];
   }
   createGameBoard();
   setupBoard();
   blnGameOn = true;
   blnHideTiles = false;
   if(numGreens > 0)
   {
      showHelp("greenSquaresHere" + locName[whatPlace] + "" + greenType);
   }
   if(level == 1)
   {
      trace("play level fade" + levelFade);
      levelFade.play();
   }
}
function convertXML()
{
   var _loc1_ = "<puzzles><easy><puzzle greenType=\"1\"/><puzzle steps=\"20\" rands=\"0\" columns=\"10\" rows=\"6\" boxPoints=\"1\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"100\" greenType=\"1\"/><puzzle steps=\"20\" rands=\"0\" columns=\"10\" rows=\"6\" boxPoints=\"1\" exits=\"1\" goldForExit=\"0\" percentGreen=\"50\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"100\" greenType=\"1\"/><puzzle steps=\"20\" rands=\"0\" columns=\"10\" rows=\"6\" boxPoints=\"1\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"50\" greenType=\"1\"/><puzzle steps=\"20\" rands=\"0\" columns=\"10\" rows=\"6\" boxPoints=\"1\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"25\" rands=\"0\" columns=\"10\" rows=\"6\" boxPoints=\"2\" exits=\"1\" goldForExit=\"0\" percentGreen=\"30\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"20\" greenType=\"1\"/><puzzle steps=\"25\" rands=\"5\" columns=\"10\" rows=\"6\" boxPoints=\"2\" exits=\"1\" goldForExit=\"0\" percentGreen=\"40\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"25\" rands=\"8\" columns=\"10\" rows=\"6\" boxPoints=\"2\" exits=\"1\" goldForExit=\"0\" percentGreen=\"40\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"20\" greenType=\"1\"/><puzzle steps=\"25\" rands=\"10\" columns=\"10\" rows=\"6\" boxPoints=\"2\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"30\" greenType=\"1\"/><puzzle steps=\"25\" rands=\"5\" columns=\"10\" rows=\"6\" boxPoints=\"2\" exits=\"1\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"20\" rands=\"0\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"80\" greenType=\"1\"/><puzzle steps=\"30\" rands=\"0\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"50\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"20\" greenType=\"1\"/><puzzle steps=\"30\" rands=\"0\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"40\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"30\" rands=\"5\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"30\" rands=\"10\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"80\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"20\" rands=\"5\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"80\" greenType=\"2\"/><puzzle steps=\"30\" rands=\"0\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"50\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"20\" greenType=\"2\"/><puzzle steps=\"30\" rands=\"0\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"40\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"30\" rands=\"5\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"60\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"30\" rands=\"10\" columns=\"10\" rows=\"7\" boxPoints=\"3\" exits=\"1\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"30\" rands=\"0\" columns=\"10\" rows=\"6\" boxPoints=\"4\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"100\" greenType=\"2\"/><puzzle steps=\"30\" rands=\"0\" columns=\"10\" rows=\"6\" boxPoints=\"4\" exits=\"1\" goldForExit=\"0\" percentGreen=\"20\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"100\" greenType=\"1\"/><puzzle steps=\"30\" rands=\"0\" columns=\"10\" rows=\"9\" boxPoints=\"4\" exits=\"1\" goldForExit=\"0\" percentGreen=\"60\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"10\" greenType=\"1\"/><puzzle steps=\"30\" rands=\"5\" columns=\"10\" rows=\"9\" boxPoints=\"4\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"50\" greenType=\"1\"/><puzzle steps=\"30\" rands=\"20\" columns=\"10\" rows=\"9\" boxPoints=\"4\" exits=\"1\" goldForExit=\"0\" percentGreen=\"20\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"5\" greenType=\"2\"/><puzzle steps=\"35\" rands=\"0\" columns=\"10\" rows=\"9\" boxPoints=\"6\" exits=\"1\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"35\" rands=\"0\" columns=\"10\" rows=\"6\" boxPoints=\"6\" exits=\"1\" goldForExit=\"0\" percentGreen=\"0\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"  0\" greenType=\"1\"/><puzzle steps=\"35\" rands=\"10\" columns=\"10\" rows=\"9\" boxPoints=\"6\" exits=\"1\" goldForExit=\"0\" percentGreen=\"40\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"35\" rands=\"20\" columns=\"10\" rows=\"9\" boxPoints=\"7\" exits=\"1\" goldForExit=\"0\" percentGreen=\"80\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"35\" rands=\"0\" columns=\"10\" rows=\"9\" boxPoints=\"7\" exits=\"1\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"2\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"40\" rands=\"10\" columns=\"10\" rows=\"9\" boxPoints=\"7\" exits=\"2\" goldForExit=\"0\" percentGreen=\"80\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"40\" rands=\"10\" columns=\"10\" rows=\"9\" boxPoints=\"8\" exits=\"1\" goldForExit=\"0\" percentGreen=\"40\" levelTime = \"20\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"40\" rands=\"10\" columns=\"10\" rows=\"9\" boxPoints=\"8\" exits=\"1\" goldForExit=\"0\" percentGreen=\"60\" levelTime = \"20\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"100\" greenType=\"2\"/><puzzle steps=\"40\" rands=\"10\" columns=\"10\" rows=\"9\" boxPoints=\"8\" exits=\"2\" goldForExit=\"0\" percentGreen=\"70\" levelTime = \"20\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"40\" rands=\"20\" columns=\"10\" rows=\"9\" boxPoints=\"9\" exits=\"1\" goldForExit=\"0\" percentGreen=\"60\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"40\" rands=\"20\" columns=\"10\" rows=\"9\" boxPoints=\"9\" exits=\"1\" goldForExit=\"0\" percentGreen=\"80\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"40\" rands=\"25\" columns=\"10\" rows=\"9\" boxPoints=\"9\" exits=\"2\" goldForExit=\"0\" percentGreen=\"90\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"40\" rands=\"25\" columns=\"10\" rows=\"9\" boxPoints=\"10\" exits=\"1\" goldForExit=\"0\" percentGreen=\"60\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"40\" rands=\"10\" columns=\"10\" rows=\"9\" boxPoints=\"10\" exits=\"1\" goldForExit=\"0\" percentGreen=\"80\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"50\" rands=\"15\" columns=\"10\" rows=\"9\" boxPoints=\"10\" exits=\"2\" goldForExit=\"0\" percentGreen=\"60\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"50\" rands=\"20\" columns=\"10\" rows=\"9\" boxPoints=\"11\" exits=\"1\" goldForExit=\"0\" percentGreen=\"80\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"50\" rands=\"20\" columns=\"10\" rows=\"9\" boxPoints=\"11\" exits=\"1\" goldForExit=\"0\" percentGreen=\"90\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"50\" rands=\"0\" columns=\"10\" rows=\"9\" boxPoints=\"11\" exits=\"2\" goldForExit=\"0\" percentGreen=\"80\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"50\" rands=\"10\" columns=\"10\" rows=\"9\" boxPoints=\"12\" exits=\"1\" goldForExit=\"0\" percentGreen=\"90\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"60\" rands=\"15\" columns=\"10\" rows=\"9\" boxPoints=\"12\" exits=\"1\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"60\" rands=\"20\" columns=\"10\" rows=\"9\" boxPoints=\"12\" exits=\"2\" goldForExit=\"0\" percentGreen=\"90\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"1\"/><puzzle steps=\"60\" rands=\"0\" columns=\"10\" rows=\"9\" boxPoints=\"13\" exits=\"1\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"60\" rands=\"10\" columns=\"10\" rows=\"9\" boxPoints=\"13\" exits=\"1\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"60\" rands=\"15\" columns=\"10\" rows=\"9\" boxPoints=\"13\" exits=\"2\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"0\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/><puzzle steps=\"60\" rands=\"15\" columns=\"10\" rows=\"9\" boxPoints=\"14\" exits=\"2\" goldForExit=\"0\" percentGreen=\"100\" levelTime = \"30\" teleport = \"1\" springBoard=\"0\" walkOver=\"1\" stablePercent=\"0\" greenType=\"2\"/></easy><example></example></puzzles>";
   puzzle_XML = new XML(_loc1_);
   trace(xmlName);
}
function loadPuzzleValues()
{
   trace("Loading puzzle vars");
   convertXML();
   for(count = 0; count < puzzle_XML.firstChild.childNodes[0].childNodes.length; count++)
   {
      levelArray[count] = puzzle_XML.firstChild.childNodes[0].childNodes[count];
      saveLevelsArray[count] = 0;
   }
}
function decodeLevel(theNum)
{
   numColumns = Number(levelArray[theNum].attributes.columns);
   numRows = Number(levelArray[theNum].attributes.rows);
   boxPoints = Number(levelArray[theNum].attributes.boxPoints);
   forceUnder = numSteps = Number(levelArray[theNum].attributes.steps);
   numRands = Number(levelArray[theNum].attributes.rands);
   exits = Number(levelArray[theNum].attributes.exits);
   goldForExit = Number(levelArray[theNum].attributes.goldForExit);
   percentGreen = Number(levelArray[theNum].attributes.percentGreen);
   levelTime = Number(levelArray[theNum].attributes.levelTime);
   teleport = Number(levelArray[theNum].attributes.teleport);
   springBoard = Number(levelArray[theNum].attributes.springBoard);
   walkOver = Number(levelArray[theNum].attributes.walkOver);
   stablePercent = Number(levelArray[theNum].attributes.stablePercent);
   greenType = Number(levelArray[theNum].attributes.greenType);
   playFieldHeight = platformHeight * numRows;
}
function changeMSGbackground()
{
   trace("changeing backgroundS");
   stdDisplayMsg.msgBoard.gotoAndStop(whatPlace);
   bg.gotoAndStop(whatPlace);
   gui.guiBoard.gotoAndStop(whatPlace);
   welcome.welcomeMSG.gotoAndStop(whatPlace);
   helpMessage.okHelp.okyDoky.gotoAndStop(whatPlace);
   helpMessage.helpMSG.gotoAndStop(whatPlace);
   endMessage.endingMSG.gotoAndStop(whatPlace);
   pauseMessage.pauseMSG.gotoAndStop(whatPlace);
   stdDisplayMsg.okyDoky.gotoAndStop(whatPlace);
   rulesMC.playerRules.gotoAndStop(whatPlace);
   rulesMC.singleOne.gotoAndStop(whatPlace);
   rulesMC.doubleOne.gotoAndStop(whatPlace);
   rulesMC.stableOne.gotoAndStop(whatPlace);
   rulesMC.getOne.gotoAndStop(whatPlace);
   rulesMC.getTwo.gotoAndStop(whatPlace);
   rulesMC.okButton.okyDoky.gotoAndStop(whatPlace);
   rulesMC.msgBoard.gotoAndStop(whatPlace);
}
function createGameBoard()
{
   startPlatformX = 0;
   startPlatformY = 0;
   numGreens = 0;
   var _loc1_ = Math.floor(numColumns / 2);
   var _loc2_ = Math.floor(numRows / 2);
   var _loc5_ = 0;
   var _loc6_ = 0;
   var _loc7_ = 0;
   var _loc4_ = 0;
   var _loc3_ = 0;
   var _loc10_ = 0;
   var _loc11_ = undefined;
   var _loc8_ = 0;
   var _loc9_ = 0;
   do
   {
      numUnstableSteps = new Array(0, 0, 0, 0, 0, 0, 0, 0);
      removeClips();
      coinGateMc.removeMovieClip();
      gameBoard = new Array(numColumns);
      for(countX = 0; countX < numColumns; countX++)
      {
         gameBoard[countX] = new Array(numRows);
         for(countY = 0; countY < numRows; countY++)
         {
            gameBoard[countX][countY] = 0;
         }
      }
      _loc1_ = Math.floor(numColumns / 2);
      _loc2_ = Math.floor(numRows / 2);
      _loc5_ = 0;
      _loc6_ = 0;
      _loc7_ = 0;
      _loc4_ = 0;
      numGreens = 0;
      _loc10_ = 0;
      _loc3_ = 0;
      _loc8_ = teleport;
      _loc9_ = springBoard;
      _loc11_;
      for(count = 0; count < numSteps; count++)
      {
         _loc3_ = 100;
         do
         {
            _loc5_ = _loc1_;
            _loc6_ = _loc2_;
            _loc4_ = -1 + 2 * g_fGetRandomValue(2);
            _loc7_ = g_fGetRandomValue(2);
            if(_loc7_ == 0)
            {
               _loc5_ += _loc4_;
            }
            else
            {
               _loc6_ += _loc4_;
            }
            _loc3_--;
            if(_loc3_ < 0)
            {
               break;
            }
            buildMe = checkWhatToBuild(_loc5_, _loc6_, count, startPlatformX, startPlatformY);
         }
         while(buildMe == "no");
         if(_loc3_ < 0)
         {
            _loc10_ += numSteps - count;
            break;
         }
         oldBuildingX = _loc1_;
         oldBuildingY = _loc2_;
         _loc1_ = _loc5_;
         _loc2_ = _loc6_;
         justBuilt = buildMe;
         switch(buildMe)
         {
            case "start":
               addBlockHere(_loc1_, _loc2_);
               if(g_fGetRandomValue(100) < stablePercent)
               {
                  gameBoard[_loc1_][_loc2_].stable = true;
                  gameBoard[_loc1_][_loc2_].numSteps = 100000;
               }
               else
               {
                  numUnstableSteps[1]++;
               }
               break;
            case "end":
               addBlockHere(_loc1_, _loc2_);
               break;
            case "new":
               if(_loc9_ > 0 && g_fGetRandomValue(numSteps - (count + 1)) < _loc9_ && count > 0)
               {
                  landingX = _loc1_;
                  landingY = _loc2_;
                  if(_loc7_ == 0)
                  {
                     landingX += _loc4_ * 2;
                  }
                  else
                  {
                     landingY += _loc4_ * 2;
                  }
                  if("new" == checkWhatToBuild(landingX, landingY, count, startPlatformX, startPlatformY))
                  {
                     _loc9_--;
                     showHelp("springBoardSquares");
                     addBlockHere(_loc1_, _loc2_);
                     gameBoard[_loc1_][_loc2_].platformImg.gotoAndStop("springBoardFrame");
                     gameBoard[_loc1_][_loc2_].springBoard = true;
                     _loc1_ = landingX;
                     _loc2_ = landingY;
                     numUnstableSteps[1] += 1;
                  }
               }
               addBlockHere(_loc1_, _loc2_);
               if(_loc8_ > 0 && g_fGetRandomValue(numSteps - (count + 1)) < _loc8_ && count > 0)
               {
                  _loc8_--;
                  showHelp("teleportSquares");
                  gameBoard[_loc1_][_loc2_].platformImg.gotoAndStop("teleportFrame");
                  gameBoard[_loc1_][_loc2_].teleport = true;
                  do
                  {
                     myTeleportX = g_fGetRandomValue(numColumns);
                     myTeleportY = g_fGetRandomValue(numRows);
                  }
                  while("new" != checkWhatToBuild(myTeleportX, myTeleportY, count, startPlatformX, startPlatformY));
                  gameBoard[_loc1_][_loc2_].teleportToX = myTeleportX;
                  gameBoard[_loc1_][_loc2_].teleportToY = myTeleportY;
                  addBlockHere(myTeleportX, myTeleportY);
                  gameBoard[myTeleportX][myTeleportY].platformImg.gotoAndStop("teleportFrame");
                  gameBoard[myTeleportX][myTeleportY].platformImg.placeCover.gotoAndStop("stableFrame");
                  gameBoard[myTeleportX][myTeleportY].teleport = true;
                  gameBoard[myTeleportX][myTeleportY].teleportToX = _loc1_;
                  gameBoard[myTeleportX][myTeleportY].teleportToY = _loc2_;
                  _loc1_ = myTeleportX;
                  _loc2_ = myTeleportY;
                  numUnstableSteps[1] += 2;
                  break;
               }
               else
               {
                  if(1 + g_fGetRandomValue(100) < percentGreen)
                  {
                     gameBoard[_loc1_][_loc2_].attachMovie("greenSquaresHere" + locName[whatPlace] + "" + greenType, "needToGetPrize", 1);
                     gameBoard[_loc1_][_loc2_].green = true;
                     numGreens++;
                  }
                  if(g_fGetRandomValue(100) < stablePercent)
                  {
                     gameBoard[_loc1_][_loc2_].stable = true;
                     gameBoard[_loc1_][_loc2_].numSteps = 100000;
                  }
                  else
                  {
                     numUnstableSteps[1]++;
                  }
               }
               break;
            case "old":
               numUnstableSteps[gameBoard[_loc1_][_loc2_].numSteps]--;
               gameBoard[_loc1_][_loc2_].numSteps++;
               if(g_fGetRandomValue(100) < stablePercent)
               {
                  gameBoard[_loc1_][_loc2_].stable = true;
                  gameBoard[_loc1_][_loc2_].numSteps = 100000;
               }
               else
               {
                  numUnstableSteps[gameBoard[_loc1_][_loc2_].numSteps]++;
               }
               break;
         }
         setTileLook(gameBoard[_loc1_][_loc2_]);
         if(count == 0)
         {
            startPlatformX = _loc1_;
            startPlatformY = _loc2_;
         }
         if(count >= numSteps - 1 && justBuilt == "old")
         {
            count--;
         }
      }
   }
   while(count < forceUnder);
   if(gameBoard[_loc1_][_loc2_].green)
   {
      gameBoard[_loc1_][_loc2_].green = false;
      gameBoard[_loc1_][_loc2_].needToGetPrize.removeMovieClip();
      gameBoard[_loc1_][_loc2_].needToGetPrize = false;
      numGreens--;
      gameBoard[_loc1_][_loc2_].green = undefined;
   }
   endPlatformX = _loc1_;
   endPlatformY = _loc2_;
   totalUnstableSteps = 0;
   trace(numUnstableSteps);
   for(count = 0; count < numUnstableSteps.length; count++)
   {
      totalUnstableSteps += numUnstableSteps[count];
   }
   for(count = 0; count < numRands + _loc10_; count++)
   {
      _loc3_ = 10000;
      do
      {
         do
         {
            myrandX = g_fGetRandomValue(numColumns);
            myrandY = g_fGetRandomValue(numRows);
            _loc3_--;
            if(_loc3_ < 0)
            {
               break;
            }
         }
         while(gameBoard[myrandX][myrandY] != 0);
         if(_loc3_ < 0)
         {
            break;
         }
      }
      while((gameBoard[myrandX + 1][myrandY] == 0 || gameBoard[myrandX + 1][myrandY] == undefined) && (gameBoard[myrandX - 1][myrandY] == 0 || gameBoard[myrandX - 1][myrandY] == undefined) && (gameBoard[myrandX][myrandY + 1] == 0 || gameBoard[myrandX][myrandY + 1] == undefined) && (gameBoard[myrandX][myrandY - 1] == 0 || gameBoard[myrandX][myrandY - 1] == undefined));
      if(_loc3_ > 0)
      {
         addBlockHere(myrandX, myrandY);
         if(g_fGetRandomValue(100) < stablePercent)
         {
            gameBoard[myrandX][myrandY].stable = true;
            gameBoard[myrandX][myrandY].numSteps = 100000;
         }
         else
         {
            numUnstableSteps[1]++;
         }
      }
      setTileLook(gameBoard[myrandX][myrandY]);
   }
   for(count = 1; count < exits; count++)
   {
      _loc3_ = 10000;
      do
      {
         do
         {
            myrandX = g_fGetRandomValue(numColumns);
            myrandY = g_fGetRandomValue(numRows);
            _loc3_--;
            if(_loc3_ < 0)
            {
               break;
            }
         }
         while(gameBoard[myrandX][myrandY] != 0);
         if(_loc3_ < 0)
         {
            break;
         }
      }
      while((gameBoard[myrandX + 1][myrandY] == 0 || gameBoard[myrandX + 1][myrandY] == undefined) && (gameBoard[myrandX - 1][myrandY] == 0 || gameBoard[myrandX - 1][myrandY] == undefined) && (gameBoard[myrandX][myrandY + 1] == 0 || gameBoard[myrandX][myrandY + 1] == undefined) && (gameBoard[myrandX][myrandY - 1] == 0 || gameBoard[myrandX][myrandY - 1] == undefined));
      if(_loc3_ > 0)
      {
         addBlockHere(myrandX, myrandY);
         gameBoard[myrandX][myrandY].finish = true;
         gameBoard[myrandX][myrandY].green = true;
         gameBoard[myrandX][myrandY].platformImg.gotoAndStop("finishFrame");
      }
   }
}
function checkWhatToBuild(x, y, myStep, startPlatX, startPlatY) /*: 7 3 2 4 6 5 */
{
   var _loc1_ = "new";
   if(x < 0 || y < 0 || x > numColumns || y > numRows || x == startPlatX && y == startPlatY)
   {
      buildMe = "no";
   }
   if(myStep == 0)
   {
      _loc1_ = "start";
   }
   else if(gameBoard[x][y] != 0)
   {
      if(myStep >= forceUnder || gameBoard[x][y].teleport == true || gameBoard[x][y].springBoard == true)
      {
         _loc1_ = "no";
      }
      else if(gameBoard[x][y].numSteps < walkOver)
      {
         _loc1_ = "old";
      }
      else
      {
         _loc1_ = "no";
      }
   }
   else if(_loc1_ == "new" && myStep == numSteps - 1)
   {
      _loc1_ = "end";
   }
   return _loc1_;
}
function setTileLook(myObj)
{
   if(myObj.stable == true)
   {
      myObj.platformImg.placeCover.gotoAndStop("stableFrame");
   }
   else
   {
      myObj.platformImg.placeCover.gotoAndStop(myObj.numSteps);
   }
}
function addBlockHere(countXH, countYH)
{
   if(gameBoard[countXH][countYH] == 0)
   {
      var blockName = "bombBoxX" + countXH + "Y" + countYH;
      if(whatPlace == 1)
      {
         gameField.attachMovie("bombBoxHell", blockName, platformDepth + countYH * 1000 + (countYH * numColumns + countXH));
      }
      else if(whatPlace == 2)
      {
         gameField.attachMovie("bombBoxPurg", blockName, platformDepth + countYH * 1000 + (countYH * numColumns + countXH));
      }
      else if(whatPlace == 3)
      {
         gameField.attachMovie("bombBoxHeaven", blockName, platformDepth + countYH * 1000 + (countYH * numColumns + countXH));
      }
      blockName = eval("gameField." + blockName);
      blockName.gridY = countYH;
      blockName.gridX = countXH;
      blockName.myRow = countYH;
      blockName.myColumn = countXH;
      blockName.finish = false;
      blockName.locX = blockName._x;
      blockName.locY = blockName._y;
      blockName.teleportToX = 0;
      blockName.teleportToY = 0;
      blockName.teleport = false;
      blockName.numSteps = 1;
      blockName.stable = false;
      blockName.viableMovesX = new Array();
      blockName.viableMovesY = new Array();
      blockName.viableMovesX[countXH] = true;
      blockName.viableMovesY[countYH] = true;
      blockName.green = false;
      blockName.hell = true;
      blockName.purg = false;
      blockName.heaven = false;
      perspectiviezeObject(blockName);
      gameBoard[countXH][countYH] = blockName;
   }
}
function perspectiviezeObject(myObj)
{
   xWack = 2;
   yWack = 3.5;
   yScaleWack = 2.3;
   var _loc3_ = (myObj.gridX - 5) * -1;
   var _loc2_ = numRows - 1 - myObj.gridY;
   myObj._y = myObj.gridY * (platformHeight + platformSpaceBetween) + 30 + yWack * _loc2_;
   myObj._x = myObj.gridX * (platformWidth + platformSpaceBetween) + 10 + xWack * _loc3_ * _loc2_;
   myObj._x += myObj.gridY * 10;
   myObj._xscale = 100 - _loc2_ * yScaleWack;
   myObj._yscale = 100 - _loc2_ * yScaleWack;
   myObj._y -= 50;
}
function gamePause(flag)
{
   if(flag == true)
   {
      blnGameOn = false;
   }
   else
   {
      blnGameOn = true;
   }
}
function makeSlanted(myObj)
{
   stepX = platformWidth / 2;
   stepY = platformHeight / 2;
   trace("make slanted");
   myObj._x = (myObj.myColumn + myObj.myRow) * stepX;
   myObj._x = (myObj.myColumn - myObj.myRow) * stepX;
   myObj._y /= 2;
}
function setupBoard()
{
   moveToX = startPlatformX;
   moveToY = startPlatformY;
   gameField.attachMovie("walker", "walker", walkerDepth);
   gameField.walker.X = moveToX;
   gameField.walker.Y = moveToY;
   gameField.walker.gridX = moveToX;
   gameField.walker.gridY = moveToY;
   if(gameField.walker.getDepth() != gameField.walker.gridY * 1000 + 500)
   {
      gameField.walker.swapDepths(gameField.walker.gridY * 1000 + 500);
   }
   perspectiviezeObject(gameField.walker);
   gameBoard[startPlatformX][startPlatformY].platformImg.gotoAndStop("startFrame");
   gameBoard[startPlatformX][startPlatformY].starting = true;
   if(gameBoard[startPlatformX][startPlatformY].green)
   {
      numGreens--;
      gameBoard[startPlatformX][startPlatformY].green = undefined;
      gameBoard[startPlatformX][startPlatformY].needToGetPrize.removeMovieClip();
      gameBoard[startPlatformX][startPlatformY].pointsBonus.removeMovieClip();
   }
   gameBoard[endPlatformX][endPlatformY].finish = true;
   gameBoard[endPlatformX][endPlatformY].platformImg.gotoAndStop("finishFrame");
   trace(goldForExit + "  " + totalUnstableSteps);
   if(goldForExit > 0 && totalUnstableSteps > 0)
   {
      numCoinsLeft = Math.floor(totalUnstableSteps * goldForExit / 100);
      gameBoard[endPlatformX][endPlatformY].platformImg.attachMovie("coinGate", "coinGate", 100);
      coinGateMc = gameBoard[endPlatformX][endPlatformY].platformImg.coinGate;
   }
   for(countX = 0; countX < numColumns; countX++)
   {
      for(countY = 0; countY < numRows; countY++)
      {
         if(gameBoard[countX][countY].myButton != undefined && gameBoard[countX][countY] != 0)
         {
            if(level > 0 && g_fGetRandomValue(bonusChance) == 0 && !gameBoard[countX][countY].starting && !gameBoard[countX][countY].finish && !gameBoard[countX][countY].teleport)
            {
               createBonus(countX, countY);
            }
            gameBoard[countX][countY].viableMovesX[countX - 1] = true;
            gameBoard[countX][countY].viableMovesX[countX + 1] = true;
            gameBoard[countX][countY].viableMovesY[countY - 1] = true;
            gameBoard[countX][countY].viableMovesY[countY + 1] = true;
         }
      }
   }
   gameField._y = gameHeight - numRows * (platformHeight + platformSpaceBetween) - 10;
   blnWalkerMoving = false;
}
function doButtonPressed(myCountX, myCountY)
{
   if(myCountX == gameField.walker.X && myCountY == gameField.walker.Y)
   {
      sndTraped = new Sound(this);
      sndTraped.attachSound("trapped");
      sndTraped.start();
   }
   else if(gameBoard[myCountX][myCountY].myButton == undefined)
   {
      sndTraped = new Sound(this);
      sndTraped.attachSound("trapped");
      sndTraped.start();
   }
   else if(blnGameOn && !blnWalkerMoving)
   {
      if(gameBoard[gameField.walker.X][gameField.walker.Y].viableMovesX[myCountX] && gameField.walker.Y == myCountY)
      {
         moveToX = myCountX;
         blnWalkerMoving = true;
         sndHopStone = new Sound(this);
         sndHopStone.attachSound("hopStone");
         sndHopStone.start();
      }
      else if(gameBoard[gameField.walker.X][gameField.walker.Y].viableMovesY[myCountY] && gameField.walker.X == myCountX)
      {
         if(gameField.walker.Y - myCountY < 0 && gameField.walker.getDepth() != myCountY * 1000 + 500)
         {
            gameField.walker.swapDepths(myCountY * 1000 + 500);
         }
         moveToY = myCountY;
         blnWalkerMoving = true;
         sndHopStone = new Sound(this);
         sndHopStone.attachSound("hopStone");
         sndHopStone.start();
      }
      else
      {
         sndTraped = new Sound(this);
         sndTraped.attachSound("trapped");
         sndTraped.start();
      }
      if(blnWalkerMoving)
      {
         gameBoard[gameField.walker.X][gameField.walker.Y].numSteps--;
         setTileLook(gameBoard[gameField.walker.X][gameField.walker.Y]);
         if(gameBoard[gameField.walker.X][gameField.walker.Y].numSteps <= 0)
         {
            gameBoard[gameField.walker.X][gameField.walker.Y].gotoAndPlay("deadFrame");
            sndMeltStone = new Sound(this);
            sndMeltStone.attachSound("stoneFall");
            sndMeltStone.start();
            gameBoard[gameField.walker.X][gameField.walker.Y] = 0;
         }
      }
   }
   else
   {
      wrongSound.start();
   }
}
function finishMove()
{
   numMoves++;
   if(gameBoard[gameField.walker.X][gameField.walker.Y].bonusAction != undefined)
   {
      doBonusAction(gameField.walker.X, gameField.walker.Y);
      gameBoard[gameField.walker.X][gameField.walker.Y].bonusAction = undefined;
   }
   if(gameBoard[gameField.walker.X][gameField.walker.Y].green)
   {
      numGreens--;
      trace("green? " + gameBoard[gameField.walker.X][gameField.walker.Y].needToGetPrize);
      gameBoard[gameField.walker.X][gameField.walker.Y].needToGetPrize.removeMovieClip();
      gameBoard[gameField.walker.X][gameField.walker.Y].green = undefined;
      _loc4_ = new Sound(this);
      _loc4_.attachSound("waterCan");
      _loc4_.start();
      gameBoard[gameField.walker.X][gameField.walker.Y].needToGetPrize.play();
      gameBoard[gameField.walker.X][gameField.walker.Y].green = false;
      gameBoard[gameField.walker.X][gameField.walker.Y].pointsBonus.removeMovieClip();
   }
   if(gameBoard[gameField.walker.X][gameField.walker.Y].springBoard)
   {
      if(gameField.walker.moveDirection == "right")
      {
         moveToX += 2;
      }
      if(gameField.walker.moveDirection == "left")
      {
         moveToX -= 2;
      }
      if(gameField.walker.moveDirection == "down")
      {
         moveToY += 2;
      }
      if(gameField.walker.moveDirection == "up")
      {
         moveToY -= 2;
      }
      gameBoard[gameField.walker.X][gameField.walker.Y].gotoAndPlay("deadFrame");
      gameBoard[gameField.walker.X][gameField.walker.Y] = 0;
      blnWalkerMoving = true;
   }
   else if(gameBoard[gameField.walker.X][gameField.walker.Y].teleport)
   {
      trace("I am moving by Teleport");
      _loc3_ = gameBoard[gameField.walker.X][gameField.walker.Y].teleportToX;
      _loc2_ = gameBoard[gameField.walker.X][gameField.walker.Y].teleportToY;
      moveToX = _loc3_;
      moveToY = _loc2_;
      gameBoard[gameField.walker.X][gameField.walker.Y].gotoAndPlay("deadFrame");
      gameBoard[gameField.walker.X][gameField.walker.Y] = 0;
      gameField.walker.gridX = _loc3_;
      gameField.walker.gridY = _loc2_;
      gameField.walker.X = _loc3_;
      gameField.walker.Y = _loc2_;
      if(gameField.walker.getDepth() != gameField.walker.gridY * 1000 + 500)
      {
         gameField.walker.swapDepths(gameField.walker.gridY * 1000 + 500);
      }
      perspectiviezeObject(gameField.walker);
      blnWalkerMoving = false;
   }
   else if(gameBoard[gameField.walker.X][gameField.walker.Y].finish)
   {
      if(numGreens <= 0 && numCoinsLeft <= 0)
      {
         if(testPerfectRound() && numUnstableSteps[1] + numUnstableSteps[2] + numUnstableSteps[3] > 0)
         {
            perfect.play();
            doNextLevel();
         }
         else
         {
            doNextLevel();
         }
      }
      else if(numGreens > 0)
      {
         trace(greenType);
         if(greenType == 1)
         {
            takeLife("You need to get all the watering cans before you leave the level.");
         }
         else
         {
            takeLife("You need to get all the tomato pots before you leave the level.");
         }
      }
      else if(numCoinsLeft > 0)
      {
         takeLife("You need to collect " + numCoinsLeft + " more coins to pass the level.  Heaven isn't free");
      }
   }
   else
   {
      checkTrapped();
   }
}
function checkTrapped()
{
   if(gameBoard[gameField.walker.X][gameField.walker.Y] == undefined || gameBoard[gameField.walker.X][gameField.walker.Y] == 0)
   {
      takeLife("You lost a life!!");
   }
   else if(gameBoard[gameField.walker.X][gameField.walker.Y].finish != true)
   {
      if(gameBoard[gameField.walker.X - 1][gameField.walker.Y] == 0 || gameBoard[gameField.walker.X - 1][gameField.walker.Y] == undefined || gameBoard[gameField.walker.X - 1][gameField.walker.Y].dead)
      {
         if(gameBoard[gameField.walker.X + 1][gameField.walker.Y] == 0 || gameBoard[gameField.walker.X + 1][gameField.walker.Y] == undefined || gameBoard[gameField.walker.X + 1][gameField.walker.Y].dead)
         {
            if(gameBoard[gameField.walker.X][gameField.walker.Y - 1] == 0 || gameBoard[gameField.walker.X][gameField.walker.Y - 1] == undefined || gameBoard[gameField.walker.X][gameField.walker.Y - 1].dead)
            {
               if(gameBoard[gameField.walker.X][gameField.walker.Y + 1] == 0 || gameBoard[gameField.walker.X][gameField.walker.Y + 1] == undefined || gameBoard[gameField.walker.X][gameField.walker.Y + 1].dead)
               {
                  takeLife("You got trapped!");
                  return 0;
               }
            }
         }
      }
      checkedArray = new Array();
      if(gameBoard[gameField.walker.X][gameField.walker.Y].stable == true)
      {
         trace("checkedID num: " + gameField.walker.Y * numColumns + gameField.walker.X);
         checkedArray[gameField.walker.Y * numColumns + gameField.walker.X] = true;
         _loc1_ = false;
         if(checkedArray[(gameField.walker.Y - 1) * numColumns + gameField.walker.X] == undefined and gameBoard[gameField.walker.X][gameField.walker.Y - 1] != 0 && gameBoard[gameField.walker.X][gameField.walker.Y - 1] != undefined && !gameBoard[gameField.walker.X][gameField.walker.Y - 1].dead)
         {
            _loc1_ = isThisComplex(gameField.walker.X, gameField.walker.Y - 1, 0);
         }
         if(checkedArray[gameField.walker.Y * numColumns + (gameField.walker.X + 1)] == undefined and !_loc1_ && gameBoard[gameField.walker.X + 1][gameField.walker.Y] != 0 && gameBoard[gameField.walker.X + 1][gameField.walker.Y] != undefined && !gameBoard[gameField.walker.X + 1][gameField.walker.Y].dead)
         {
            _loc1_ = isThisComplex(gameField.walker.X + 1, gameField.walker.Y, 1);
         }
         if(checkedArray[(gameField.walker.Y + 1) * numColumns + gameField.walker.X] == undefined and !_loc1_ && gameBoard[gameField.walker.X][gameField.walker.Y + 1] != 0 && gameBoard[gameField.walker.X][gameField.walker.Y + 1] != undefined && !gameBoard[gameField.walker.X][gameField.walker.Y + 1].dead)
         {
            _loc1_ = isThisComplex(gameField.walker.X, gameField.walker.Y + 1, 2);
         }
         if(checkedArray[gameField.walker.Y * numColumns + (gameField.walker.X - 1)] == undefined and !_loc1_ && gameBoard[gameField.walker.X - 1][gameField.walker.Y] != 0 && gameBoard[gameField.walker.X - 1][gameField.walker.Y] != undefined && !gameBoard[gameField.walker.X - 1][gameField.walker.Y].dead)
         {
            _loc1_ = isThisComplex(gameField.walker.X - 1, gameField.walker.Y, 3);
         }
         if(_loc1_ == false)
         {
            takeLife("You got trapped!");
         }
      }
   }
}
function isThisComplex(myX, myY, nDirection) /*: 4 2 1 0 */
{
   checkedArray[myY * numColumns + myX] = true;
   if(!gameBoard[myX][myY].stable == true or gameBoard[myX][myY].finish)
   {
      return true;
   }
   else
   {
      _loc3_ = false;
      if(checkedArray[(myY - 1) * numColumns + myX] == undefined and gameBoard[myX][myY - 1] != 0 && gameBoard[myX][myY - 1] != undefined && !gameBoard[myX][myY - 1].dead)
      {
         _loc3_ = isThisComplex(myX, myY - 1, 0);
      }
      if(checkedArray[myY * numColumns + (myX + 1)] == undefined and !_loc3_ && gameBoard[myX + 1][myY] != 0 && gameBoard[myX + 1][myY] != undefined && !gameBoard[myX + 1][myY].dead)
      {
         _loc3_ = isThisComplex(myX + 1, myY, 1);
      }
      if(checkedArray[(myY + 1) * numColumns + myX] == undefined and !_loc3_ && gameBoard[myX][myY + 1] != 0 && gameBoard[myX][myY + 1] != undefined && !gameBoard[myX][myY + 1].dead)
      {
         _loc3_ = isThisComplex(myX, myY + 1, 2);
      }
      if(checkedArray[myY * numColumns + (myX - 1)] == undefined and !_loc3_ && gameBoard[myX - 1][myY] != 0 && gameBoard[myX - 1][myY] != undefined && !gameBoard[myX - 1][myY].dead)
      {
         _loc3_ = isThisComplex(myX - 1, myY, 3);
      }
      if(_loc3_ == false)
      {
         return false;
      }
      else
      {
         return true;
      }
   }
}
function takeLife(GOMSG)
{
   lives--;
   lostLife = true;
   setLifeStyle();
   sndTraped = new Sound(this);
   sndTraped.attachSound("trapped");
   sndTraped.start();
   lifeLost = true;
   if(lives >= 0)
   {
      GOMSG += "  Try again.";
      if(level > 1)
      {
         level--;
         GOMSG += "  You fell one level.";
      }
   }
   blnGameOn = false;
   level--;
   points -= 100;
   if(points < 0)
   {
      points = 0;
   }
   displayMsg(GOMSG, 180, "_parent.doNextLevel");
}
function setLifeStyle()
{
   for(countL = 0; countL <= 5; countL++)
   {
      if(countL < lives)
      {
         eval("life" + countL)._visible = true;
      }
      else
      {
         eval("life" + countL)._visible = false;
      }
   }
   eval("life" + (lives - 1)).lifeGlow.play();
}
function doNextLevel(isNew)
{
   trace("I got to the do-next-level function!");
   blnGameOn = false;
   doNextLevelBln = true;
   blnTimeBonus = false;
   removeClips();
   btnActionHolder = okButtonAction;
   okButtonAction = null;
   if(lives < 0)
   {
      gameOver();
   }
   else
   {
      level++;
      if(!lifeLost)
      {
         sndLevelComplete = new Sound(this);
         sndLevelComplete.attachSound("levelComplete");
         sndLevelComplete.start();
      }
      if(level == youWinRound)
      {
         trace("you won");
         youWon = true;
         displayMsg("Congradulations! \n You've got enough pots and water to start your own tomato garden!", 90, "_parent.gameOver");
         return;
      }
      if(level > firstHeavenLevel)
      {
         displayMsg("Welcome to level\n" + level, 90, "_parent.startNewRound");
         whatPlace = 3;
      }
      else if(level == firstHeavenLevel)
      {
         if(isNew == undefined)
         {
            attachMovie("animationBetweens", "intros", 1000);
            intros.gotoAndPlay(210);
            whatPlace = 3;
         }
         else
         {
            displayMsg("Welcome to level\n" + level, 90, "_parent.startNewRound");
            whatPlace = 3;
         }
      }
      else if(level > firstPurgLevel)
      {
         displayMsg("Welcome to level\n" + level, 90, "_parent.startNewRound");
         whatPlace = 2;
      }
      else if(level == firstPurgLevel)
      {
         if(isNew == undefined)
         {
            attachMovie("animationBetweens", "intros", 1000);
            intros.gotoAndPlay(2);
            whatPlace = 2;
         }
         else
         {
            displayMsg("Welcome to level\n" + level, 90, "_parent.startNewRound");
            whatPlace = 2;
         }
      }
      else if(level == firstPurgLevel - 1)
      {
         displayMsg("This is the last level. \n Good luck!. ", 90, "_parent.startNewRound");
         whatPlace = 1;
      }
      else
      {
         whatPlace = 1;
         if(!lostLife)
         {
            levelFade.play();
         }
         startNewRound();
      }
      for(count = 0; count < 5; count++)
      {
         eval("life" + count).gotoAndStop(whatPlace);
      }
      changeMSGbackground();
      doNextLevelBln = false;
   }
   lostLife = false;
}
function playBonusBoard(myX, myY)
{
   numPointMoves++;
   points += Math.round(boxPoints * numPointMoves);
   if(points >= numExtraLivesArray[numExtraLives])
   {
      numExtraLives++;
      lives++;
      setLifeStyle();
   }
   numCoinsLeft--;
   if(numCoinsLeft <= 0)
   {
      coinGateMc.removeMovieClip();
   }
}
function testPerfectRound()
{
   var _loc1_ = true;
   for(countA = 0; countA < numColumns; countA++)
   {
      for(countB = 0; countB < numRows; countB++)
      {
         if(gameBoard[countA][countB] == 0 || gameBoard[countA][countB] == undefined || gameBoard[countA][countB].finish == true || gameBoard[countA][countB].stable == true)
         {
         }
         else
         {
            _loc1_ = false;
         }
      }
   }
   return _loc1_;
}
function hideTiles()
{
   for(countA = 0; countA < numColumns; countA++)
   {
      for(countB = 0; countB < numRows; countB++)
      {
         gameBoard[countA][countB]._visible = false;
      }
   }
   gameField.walker._visible = false;
   blnHideTiles = true;
}
function showTiles()
{
   for(countA = 0; countA < numColumns; countA++)
   {
      for(countB = 0; countB < numRows; countB++)
      {
         gameBoard[countA][countB]._visible = true;
      }
   }
   gameField.walker._visible = true;
   blnHideTiles = false;
}
function gameOver()
{
   timeWarningSound.stop();
   if(youWon)
   {
      saveUserData();
      blnGameOn = false;
      removeClips();
      gotoAndStop("gameOverFrame");
   }
   if(lives > 0)
   {
      if(!youWon)
      {
         sndNoTime = new Sound(this);
         sndNoTime.attachSound("timeOut");
         sndNoTime.start();
         takeLife("You ran out of time!");
      }
   }
   else
   {
      saveUserData();
      blnGameOn = false;
      removeClips();
      trace("GAME OVER POINTS" + points);
      _parent.gameOver(points);
      gotoAndStop("gameOverFrame");
   }
}
function removeClips()
{
   for(countA = 0; countA < numColumns; countA++)
   {
      for(countB = 0; countB < numRows; countB++)
      {
         gameBoard[countA][countB].removeMovieClip();
      }
      gameBoard[countA].splice(0);
   }
   gameBoard.splice(0);
   gameField.walker.removeMovieClip();
   bonusBoard.gotoAndStop(1);
}
function runSunTimer()
{
   if(oldTimer == undefined)
   {
      oldTimer = timer;
   }
   if(blnTimeBonus == true)
   {
      if(timeHoldCounter == undefined)
      {
         timeHoldCounter = 1;
      }
      if(timeHolderCounter == 150)
      {
         blnTimeBonus = false;
         timeHoldCounter = undefined;
         return;
      }
   }
   else if(doNextLevelBln)
   {
      timeHoldCounter == undefined;
   }
   timerFrame = Math.floor(timer / oldTimer * 300);
   actualFrameNum = 301 - Math.floor(timer / oldTimer * 300);
   timeDial.gotoAndStop(actualFrameNum);
}
function playAgain()
{
   gotoAndPlay("startFrame");
}
function createBonus(X, Y) /*: 3 2 1 */
{
   switch(g_fGetRandomValue(2))
   {
      case 0:
         gameBoard[X][Y].bonusAction = "timerBonus";
         gameBoard[X][Y].attachMovie("timerBonus", "theBonus", 5);
         break;
   }
}
function doBonusAction(X, Y) /*: 5 4 3 */
{
   var _loc2_ = gameBoard[X][Y].bonusAction;
   switch(_loc2_)
   {
      case "timerBonus":
         blnTimeBonus = true;
         timer += 5;
         timerBonus.play();
         sndTimeBonus = new Sound(this);
         sndTimeBonus.attachSound("timeBonus");
         sndTimeBonus.start();
         break;
   }
   gameBoard[X][Y].theBonus.removeMovieClip();
}
function helpMessageOk()
{
   clickSound.start();
   helpMessage._x = -800;
   helpMessage.gotoAndStop(1);
   blnGameOn = true;
   okButtonAction = btnActionHolder;
}
function pauseMessageOk()
{
   clickSound.start();
   pauseMessage._x = -1000;
   pauseMessage.gotoAndStop(1);
   showTiles();
   blnGameOn = true;
   okButtonAction = btnActionHolder;
}
function startButton()
{
   gotoAndPlay("loadingFrame");
   clickSound.start();
}
function startButtonFunction()
{
   displayMsg("Guide Vlurp to the door before the sun comes up to get to the next level.", 8000, "_parent.startButton");
}
function KCButton()
{
   clickSound.start();
   KCScreen._x = 0;
   KCScreen._y = 0;
   btnActionHolder = okButtonAction;
   okButtonAction = KCOkButton;
}
function KCOkButton()
{
   clickSound.start();
   KCScreen._y = -700;
   blnWaitForKey = false;
   okButtonAction = btnActionHolder;
}
function clearUserData()
{
   highestPoints = 0;
   highestLevel = 0;
}
function createNewUser()
{
   userVars.data.points = highestPoints;
   userVars.data.highestLevel = highestLevel;
   userVars.data.userVars.flush();
   saveAndLoad();
}
function saveUserData()
{
   userVars.data.points = highestPoints;
   userVars.data.highestLevel = highestLevel;
   userVars.data.userVars.flush();
}
function loadUserData()
{
   highestPoints = Number(userVars.data.points);
   highestLevel = Number(userVars.data.highestLevel);
}
