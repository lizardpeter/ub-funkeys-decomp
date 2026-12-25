function timedOut()
{
   myResult.text = String("Timer ran out, you lost 5 coins!");
   if(_parent.getBalance() < 5)
   {
      displayResult("TIME RAN OUT!", true);
      bets = 0;
   }
   else
   {
      displayResult("TIME RAN OUT! \n YOU LOST 5 COINS!", true);
      bets = -5;
   }
   if(_parent != undefined)
   {
      delete this.onEnterFrame;
   }
}
function startCountDown()
{
   trace("count down");
   _smcMyCountDown._visible = true;
   _smcMyCountDown.play();
   gameStarted = true;
}
function chooseAnswer()
{
   trace("you need to choose");
}
function startGame()
{
   shufflingSound.start();
   computerPick = random(3);
   if(computerPick == 0)
   {
      computerAnswer = "stone";
      computerResult.resultMC.gotoAndStop(2);
      _smcHenchMan.play();
   }
   else if(computerPick == 1)
   {
      computerAnswer = "paper";
      computerResult.resultMC.gotoAndStop(3);
      _smcHenchMan.play();
   }
   else
   {
      computerAnswer = "sword";
      computerResult.resultMC.gotoAndStop(4);
      _smcHenchMan.play();
   }
   trace("starting frame: " + computerResult.resultMC._currentframe);
}
function showResult()
{
   turnNum++;
   _smcBattleAnimation.play();
   if(myAnswer == computerAnswer)
   {
      sortAnimations(myAnswer, "draw");
      blnDraw = true;
      eval("turn" + turnNum).gotoAndStop(4);
      numDraws++;
   }
   else if(myAnswer == "stone")
   {
      if(computerAnswer == "paper")
      {
         sortAnimations(myAnswer, "lost");
         numLost++;
         eval("turn" + turnNum).gotoAndStop(2);
      }
      else
      {
         sortAnimations(myAnswer, "won");
         numWins++;
         eval("turn" + turnNum).gotoAndStop(3);
      }
      blnDraw = false;
   }
   else if(myAnswer == "paper")
   {
      if(computerAnswer == "sword")
      {
         sortAnimations(myAnswer, "lost");
         numLost++;
         eval("turn" + turnNum).gotoAndStop(2);
      }
      else
      {
         sortAnimations(myAnswer, "won");
         numWins++;
         eval("turn" + turnNum).gotoAndStop(3);
      }
      blnDraw = false;
   }
   else if(myAnswer == "sword")
   {
      if(computerAnswer == "stone")
      {
         sortAnimations(myAnswer, "lost");
         numLost++;
         eval("turn" + turnNum).gotoAndStop(2);
      }
      else
      {
         sortAnimations(myAnswer, "won");
         numWins++;
         eval("turn" + turnNum).gotoAndStop(3);
      }
      blnDraw = false;
   }
}
function checkGameEndResult()
{
   trace("Num wins: " + numWins);
   trace("draws: " + numDraws);
   if(numWins == 2 and turnNum == 2 or numWins == 3 or numWins == 1 and numDraws == 2 or numWins == 2 and turnNum == 3)
   {
      trace("Game over you won!");
      myResult.text = String("game over you won " + bets + " coins!");
      _blGameOver = true;
      displayResult(String("GAME OVER! \n YOU WON " + bets + " COINS!"), _blGameOver);
   }
   else if(numDraws == 3 or numWins == 1 and numDraws == 1 and turnNum == 3)
   {
      trace("game over its a draw!");
      myResult.text = "game over its a draw!";
      _blGameOver = true;
      displayResult("GAME OVER! \n ITS A DRAW!", _blGameOver);
      bets = 0;
   }
   else if(numLost == 2 and turnNum == 2)
   {
      trace("game over Kane won!");
      myResult.text = String("game over Kane won and took " + bets + " coins!");
      _blGameOver = true;
      displayResult(String("GAME OVER! \n KANE WON AND TOOK " + bets + " COINS!"), _blGameOver);
      bets -= bets * 2;
   }
   else if(turnNum == 3)
   {
      trace("game over Kane won!");
      myResult.text = String("game over Kane won and took " + bets + " coins!");
      _blGameOver = true;
      displayResult(String("GAME OVER! \n KANE WON AND TOOK " + bets + " COINS!"), _blGameOver);
      bets -= bets * 2;
   }
   else
   {
      _blGameOver = false;
   }
}
function refreshComputer()
{
   trace("refrshComputer: " + computerAnswer + " number: " + computerPick);
   if(computerPick == 0)
   {
      computerResult.resultMC.gotoAndStop(2);
   }
   else if(computerPick == 1)
   {
      computerResult.resultMC.gotoAndStop(3);
   }
   else
   {
      computerResult.resultMC.gotoAndStop(4);
   }
   trace("result currentframe: " + computerResult.resultMC._currentframe);
}
function sortAnimations(myChoice, won)
{
   switch(myChoice)
   {
      case "paper":
         if(won == "won")
         {
            paper.gotoAndPlay("winFrame");
            computerResult.gotoAndPlay("gettingSmashed");
            refreshComputer();
         }
         else if(won == "lost")
         {
            paper.gotoAndPlay("gettingSmashed");
            computerResult.gotoAndPlay("winFrame");
            refreshComputer();
         }
         else
         {
            paper.gotoAndPlay("draw");
            computerResult.gotoAndPlay("draw");
            refreshComputer();
         }
         sword.gotoAndStop(1);
         stone.gotoAndStop(1);
         blnTrackingAnimation = true;
         break;
      case "stone":
         if(won == "won")
         {
            stone.gotoAndPlay("winFrame");
            computerResult.gotoAndPlay("gettingSmashed");
            refreshComputer();
         }
         else if(won == "lost")
         {
            stone.gotoAndPlay("gettingSmashed");
            computerResult.gotoAndPlay("winFrame");
            refreshComputer();
         }
         else
         {
            stone.gotoAndPlay("draw");
            computerResult.gotoAndPlay("draw");
            refreshComputer();
         }
         sword.gotoAndStop(1);
         paper.gotoAndStop(1);
         blnTrackingAnimation = true;
         break;
      case "sword":
         if(won == "won")
         {
            sword.gotoAndPlay("winFrame");
            computerResult.gotoAndPlay("gettingSmashed");
            refreshComputer();
         }
         else if(won == "lost")
         {
            sword.gotoAndPlay("gettingSmashed");
            computerResult.gotoAndPlay("winFrame");
            refreshComputer();
         }
         else
         {
            sword.gotoAndPlay("draw");
            computerResult.gotoAndPlay("draw");
            refreshComputer();
         }
         stone.gotoAndStop(1);
         paper.gotoAndStop(1);
         blnTrackingAnimation = true;
         break;
   }
}
function displayResult(type, gameOver) /*: 4 3 2 */
{
   trace("display result: " + type);
   trace("gameOver: " + gameOver);
   _smcWinLoseWindow._visible = true;
   _smcWinLoseWindow._smcResultText.text = type;
   if(gameOver == false)
   {
      _smcWinLoseWindow._smcOkButton.onRelease = function()
      {
         _smcWinLoseWindow._visible = false;
         blnMouseBlocker = false;
         startCountDown();
         myAnswer = undefined;
      };
   }
   else
   {
      delete this.onEnterFrame;
      _smcWinLoseWindow._smcOkButton.onRelease = function()
      {
         trace("send gameOver and result (bets) to wrapper: " + bets);
         this._parent._parent._parent.gameOver(Number(bets));
      };
   }
}
function timer()
{
   numTimeCounter++;
   if(!justStart and gameStarted)
   {
      numTimeCounter = 0;
      justStart = true;
   }
}
var stone;
var paper;
var sword;
var submit;
var computerResult;
var clearGame;
var myAnswer;
var computerAnswer;
var myResult;
var myBet;
var turnNum;
var numWins;
var numDraws;
var bets;
var _smcMessageWindow;
var _smcMyCountDown;
var _smcMyCountDown;
var _sbtHelp;
var numTimeCounter;
var blHelpUp;
var gameStarted;
var blnHenchmanPlaying;
var _smcBattleAnimation;
var blnTrackingAnimation;
var blnDraw;
var computerPick;
var myTimeOut = setTimeout(timedOut, 30000);
var blnMouseBlocker;
var selectSound;
var shufflingSound;
var numLost;
var _blGameOver;
var myTestBet = 100;
turnNum = 0;
numWins = 0;
numDraws = 0;
numLost = 0;
numTimeCounter = 0;
shufflingSound = new Sound(this);
shufflingSound.attachSound("shuffling");
selectSound = new Sound(this);
selectSound.attachSound("select");
_blGameOver = false;
_smcMyCountDown.gotoAndStop(1);
_smcMyCountDown._visible = false;
_smcMessageWindow._visible = false;
_smcWinLoseWindow._visible = false;
gameStarted = false;
blnHenchmanPlaying = false;
blnTrackingAnimation = false;
blnDraw = false;
if(_parent.getBalance() < 5)
{
   trace("I'm here");
   _smcMessageWindow._visible = true;
   _smcMessageWindow.helpText.text = "YOU DON'T HAVE ENOUGH MONEY TO PLAY!";
   _smcMessageWindow._smcOkButton.onPress = function()
   {
      trace("send gameOver and result (bets) to wrapper: 0");
      this._parent._parent._parent.gameOver(Number(0));
   };
}
_smcBetWindow._smcBet5.onRelease = function()
{
   _smcBetWindow._smcBet5.gotoAndStop(1);
   myBet.text = String(5);
   bets = 5;
   _smcMessageWindow._visible = true;
   _smcMessageWindow.helpText.text = "ON THE COUNT OF 3 \nCHOOSE YOUR TILE: \nSWORD BEATS PAPER \nPAPER BEATS STONE \nSTONE BEATS SWORD";
   _smcBetWindow._visible = false;
};
_smcBetWindow._smcBet5.onRollOver = function()
{
   _smcBetWindow._smcBet5.gotoAndStop(2);
};
_smcBetWindow._smcBet5.onRollOut = function()
{
   _smcBetWindow._smcBet5.gotoAndStop(1);
};
_smcBetWindow._smcBet50.onRelease = function()
{
   if(_parent.getBalance() > 49)
   {
      _smcBetWindow._smcBet5.gotoAndStop(1);
      myBet.text = String(50);
      bets = 50;
      _smcMessageWindow._visible = true;
      _smcMessageWindow.helpText.text = "ON THE COUNT OF 3 \nCHOOSE YOUR TILE: \nSWORD BEATS PAPER \nPAPER BEATS STONE \nSTONE BEATS SWORD";
      _smcBetWindow._visible = false;
   }
   else
   {
      _smcMessageWindow._visible = true;
      _smcMessageWindow.helpText.text = "YOU DON'T HAVE ENOUGH MONEY TO MAKE THIS BET";
      _smcMessageWindow._smcOkButton.onPress = function()
      {
         _smcMessageWindow._visible = false;
      };
   }
};
_smcBetWindow._smcBet50.onRollOver = function()
{
   _smcBetWindow._smcBet50.gotoAndStop(2);
};
_smcBetWindow._smcBet50.onRollOut = function()
{
   _smcBetWindow._smcBet50.gotoAndStop(1);
};
_smcBetWindow._smcBet200.onRelease = function()
{
   if(_parent.getBalance() > 199)
   {
      _smcBetWindow._smcBet5.gotoAndStop(1);
      myBet.text = String(200);
      bets = 200;
      _smcMessageWindow._visible = true;
      _smcMessageWindow.helpText.text = "ON THE COUNT OF 3 \nCHOOSE YOUR TILE: \nSWORD BEATS PAPER \nPAPER BEATS STONE \nSTONE BEATS SWORD";
      _smcBetWindow._visible = false;
   }
   else
   {
      _smcMessageWindow._visible = true;
      _smcMessageWindow.helpText.text = "YOU DON'T HAVE ENOUGH MONEY TO MAKE THIS BET";
      _smcMessageWindow._smcOkButton.onPress = function()
      {
         _smcMessageWindow._visible = false;
      };
   }
};
_smcBetWindow._smcBet200.onRollOver = function()
{
   _smcBetWindow._smcBet200.gotoAndStop(2);
};
_smcBetWindow._smcBet200.onRollOut = function()
{
   _smcBetWindow._smcBet200.gotoAndStop(1);
};
_smcMessageWindow._smcOkButton.onRelease = function()
{
   trace("pressed OK");
   if(blnHenchmanPlaying == true)
   {
      _smcHenchMan.play();
      blnHenchmanPlaying = false;
   }
   else
   {
      startCountDown();
   }
   _smcMessageWindow._visible = false;
};
_sbtHelp.onRelease = function()
{
   trace("this is the henchmans currentFrame: " + _smcHenchMan._currentframe);
   if(blHelpUp)
   {
      _smcMessageWindow._visible = false;
      blnPaused = false;
      blHelpUp = false;
   }
   else if(_smcHenchMan._currentframe == 1)
   {
      _smcMessageWindow._visible = true;
      _smcMessageWindow.helpText.text = "ON THE COUNT OF 3 \nCHOOSE YOUR TILE: \nSWORD BEATS PAPER \nPAPER BEATS STONE \nSTONE BEATS SWORD";
      blnPaused = true;
      blHelpUp = true;
   }
   else
   {
      _smcHenchMan.stop();
      _smcMessageWindow._visible = true;
      _smcMessageWindow.helpText.text = "SWORD BEATS PAPER \nPAPER BEATS STONE \nSTONE BEATS SWORD";
      blnHenchmanPlaying = true;
      blnPaused = true;
      blHelpUp = true;
   }
};
stone.myHitArea.onRollOver = function()
{
   trace("rollOver stone");
   stone.gotoAndStop(2);
};
stone.myHitArea.onRollOut = function()
{
   if(myAnswer != "stone")
   {
      stone.gotoAndStop(1);
   }
};
stone.myHitArea.onReleaseOutside = function()
{
   stone.gotoAndStop(1);
};
stone.myHitArea.onRelease = function()
{
   if(blnMouseBlocker)
   {
      return;
   }
   selectSound.start();
   myAnswer = "stone";
   trace(myAnswer);
   paper.gotoAndStop(1);
   sword.gotoAndStop(1);
   stone.gotoAndStop(2);
   clearTimeout(myTimeOut);
   startGame();
};
paper.myHitArea.onRollOver = function()
{
   trace("rollOver paper");
   paper.gotoAndStop(2);
};
paper.myHitArea.onRollOut = function()
{
   if(myAnswer != "paper")
   {
      paper.gotoAndStop(1);
   }
};
paper.myHitArea.onReleaseOutside = function()
{
   paper.gotoAndStop(1);
};
paper.myHitArea.onRelease = function()
{
   if(blnMouseBlocker)
   {
      return;
   }
   selectSound.start();
   myAnswer = "paper";
   trace(myAnswer);
   paper.gotoAndStop(2);
   sword.gotoAndStop(1);
   stone.gotoAndStop(1);
   clearTimeout(myTimeOut);
   startGame();
};
sword.myHitArea.onRollOver = function()
{
   trace("rollOver sword");
   sword.gotoAndStop(2);
};
sword.myHitArea.onRollOut = function()
{
   if(myAnswer != "sword")
   {
      sword.gotoAndStop(1);
   }
};
sword.myHitArea.onReleaseOutside = function()
{
   sword.gotoAndStop(1);
};
sword.myHitArea.onRelease = function()
{
   if(blnMouseBlocker)
   {
      return;
   }
   selectSound.start();
   myAnswer = "sword";
   trace(myAnswer);
   paper.gotoAndStop(1);
   sword.gotoAndStop(2);
   stone.gotoAndStop(1);
   clearTimeout(myTimeOut);
   startGame();
};
submit.onRelease = function()
{
   trace(myAnswer);
   if(myAnswer == undefined)
   {
      chooseAnswer();
   }
   else
   {
      startGame();
   }
};
clearGame.onRelease = function()
{
   myAnswer = undefined;
   computerAnswer = undefined;
   computerResult.gotoAndStop(1);
   paper.gotoAndStop(1);
   sword.gotoAndStop(1);
   stone.gotoAndStop(1);
};
onEnterFrame = function()
{
   if(_smcMyCountDown._currentframe == 65)
   {
      _smcMyCountDown.gotoAndStop(1);
      _smcMyCountDown._visible = false;
   }
   if(_parent == undefined)
   {
      trace("break!");
      timedOut();
   }
   if(_smcHenchMan._currentframe > 2)
   {
      blnMouseBlocker = true;
   }
   else
   {
   }
   if(blnTrackingAnimation)
   {
      if(computerResult._currentframe == 70 or computerResult._currentframe == 71)
      {
         if(turnNum == 3 or turnNum == 2)
         {
            checkGameEndResult();
         }
         if(_blGameOver == false)
         {
            if(computerAnswer == "paper" and myAnswer == "stone")
            {
               displayResult("PAPER BEATS STONE! \nYOU LOST!", false);
            }
            else if(computerAnswer == "sword" and myAnswer == "paper")
            {
               displayResult("SWORD BEATS PAPER! \nYOU LOST!", false);
            }
            else if(computerAnswer == "stone" and myAnswer == "sword")
            {
               displayResult("STONE BEATS SWORD! \nYOU LOST!", false);
            }
         }
         blnTrackingAnimation = false;
      }
      else if(computerResult._currentframe == 110 or computerResult._currentframe == 111)
      {
         trace("display message: lost");
         if(turnNum == 3 or turnNum == 2)
         {
            checkGameEndResult();
         }
         if(_blGameOver == false)
         {
            if(computerAnswer == "stone" and myAnswer == "paper")
            {
               displayResult("PAPER BEATS STONE! \nYOU WON!", false);
            }
            else if(computerAnswer == "paper" and myAnswer == "sword")
            {
               displayResult("SWORD BEATS PAPER! \nYOU WON!", false);
            }
            else if(computerAnswer == "sword" and myAnswer == "stone")
            {
               displayResult("STONE BEATS SWORD! \nYOU WON!", false);
            }
         }
         blnTrackingAnimation = false;
      }
      else if(computerResult._currentframe > 156)
      {
         if(turnNum == 3)
         {
            checkGameEndResult();
         }
         else
         {
            displayResult("ITS A DRAW!", false);
         }
         blnTrackingAnimation = false;
      }
   }
   if(blHelpUp)
   {
   }
   else
   {
   }
};
