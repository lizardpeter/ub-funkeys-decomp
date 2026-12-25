function doEnemyAction(myAction, nDamage)
{
   trace("doEnemyAction  " + myAction);
   enemyAction = myAction;
   enemyMc.nDamage = nDamage;
   enemyMc.enemyMc.gotoAndPlay(myAction + "Frame");
   if(enemyAction == "dodgeLeft" || enemyAction == "dodgeRight")
   {
      dodgeSound.start();
   }
}
function doHitFunctionEnemy(damage)
{
   doHitEnemy(damage);
   if(!enemyMc.enemyMc._isEnemyBeforeKick && enemyAction != "knockedOut")
   {
      enemyAction = "hitUp";
      enemyMc.enemyMc.gotoAndPlay("hitUpFrame");
   }
}
function doHitFunction(damage)
{
   trace("doHitFunction::" + damage);
   if(heroAction != "knockedOut")
   {
      heroAction = "hitUp";
      heroMc.gotoAndPlay("hitUpFrame");
   }
   resetPowerLevel();
   blnMouseDown = false;
   startSpotX = 0;
   startSpotY = 0;
   cursor.gotoAndStop("holdFrame");
   doHitHero(damage);
}
function startNewMPGame(nHP0, nHP1, nLives0, nLives1) /*: 6 5 4 3 2 */
{
   _parent.gameStart();
   mcLivesHolder = new Array(livesCounter, livesCounterAdd);
   _aLives = new Array(nLives0, nLives1);
   mcLivesHolder[0].gotoAndStop(4 - nLives0);
   mcLivesHolder[1].gotoAndStop(4 - nLives1);
   topHud.powerDemonstrator._visible = false;
   blnEnemyBytesLoaded = false;
   doEnemyHpMorph(1);
   doHeroHpMorph(1);
   heroAction = "rest";
   heroMc.gotoAndStop("restFrame");
   heroDazeLevel = 0;
   enemyDazeLevel = 0;
   heroHitPoints = nHP0;
   enemyHitPoints = nHP1;
   currentEnemy.myPowerLevel = 1;
   totalEnemyHitPoints = nHP1;
   totalHeroHitPoints = nHP0;
   heroPowerLevel = 1;
   enemyAction = "rest";
   enemyMc.enemyMc.gotoAndStop("restFrame");
   pointsText.text = "";
   heroAction = "rest";
   blnGameOn = true;
   startSpotting();
}
function loadEnemy()
{
   trace("loadEnemy");
   currentEnemy = new Object();
   currentEnemy.myFace = "enemyFace";
   currentEnemy.myMc = "enemy";
   enemyMc.createEmptyMovieClip("enemyMc", 5);
   enemyMc.enemyMc.loadMovie(path_s + "boxing/" + currentEnemy.myMc + ".swf");
   trace(path_s + "boxing/" + currentEnemy.myMc + ".swf");
}
function MPKnockOutHero()
{
   doHeroHpMorph(17);
   blnGameOn = false;
   loseSound.start();
   _aLives[0]--;
   mcLivesHolder[0].gotoAndStop(4 - _aLives[0]);
   if(_aLives[0] * _aLives[1] > 0)
   {
      displayMsg("GET UP!", 60, "_parent.sendReadyToPlay");
   }
   resetPowerLevel();
   blnMouseDown = false;
   startSpotX = 0;
   startSpotY = 0;
   cursor.gotoAndStop("holdFrame");
}
function MPKnockOutEnemy()
{
   doEnemyHpMorph(17);
   blnGameOn = false;
   trace("MPKnockOutEnemy");
   _aLives[1]--;
   mcLivesHolder[1].gotoAndStop(4 - _aLives[1]);
   if(_aLives[0] * _aLives[1] > 0)
   {
      displayMsg("WELL DONE!", 60, "_parent.sendReadyToPlay");
   }
   resetPowerLevel();
   blnMouseDown = false;
   startSpotX = 0;
   startSpotY = 0;
   cursor.gotoAndStop("holdFrame");
}
function sendReadyToPlay(Void)
{
   if(_aLives[0] * _aLives[1] > 0)
   {
      cGamePlugin.sendReadyToGame();
   }
}
function newMPRound(nHP0, nHP1, nLives0, nLives1) /*: 5 4 3 2 1 */
{
   trace("newMPRound");
   if(!_bPause)
   {
      Mouse.hide();
   }
   doEnemyHpMorph(1);
   doHeroHpMorph(1);
   heroAction = "rest";
   heroMc.gotoAndStop("restFrame");
   heroDazeLevel = 0;
   enemyDazeLevel = 0;
   heroHitPoints = nHP0;
   enemyHitPoints = nHP1;
   totalEnemyHitPoints = nHP1;
   totalHeroHitPoints = nHP0;
   enemyMc.enemyMc._isEnemyBeforeKick = false;
   enemyAction = "rest";
   enemyMc.enemyMc.gotoAndStop("restFrame");
   _aLives[0] = nLives0;
   _aLives[1] = nLives1;
   mcLivesHolder[0].gotoAndStop(4 - nLives0);
   mcLivesHolder[1].gotoAndStop(4 - nLives1);
   topHud.powerDemonstrator._visible = false;
   blnGameOn = true;
   startSpotting();
}
var mcLivesHolder;
var _aLives;
