function u_fStartGame()
{
   if(checkBeforeGameOn == false)
   {
      pausedBeforeStarting = true;
   }
   else
   {
      Mouse.hide();
      buzzSnd.stop();
      createGameBoard();
      setupBoard();
      startNewRound();
      g_blnGameStarted = true;
      g_blnPlayEnable = true;
   }
}
function u_fInitGame()
{
   numOriginalSeed = g_numRandomSeed;
   init();
   numTotalTime = 600;
   mcTimer.setTimer(numTotalTime);
   scratchMessageTime = 0;
   slapNow = true;
   blnStartGame = false;
   blnGameOver = false;
   blnGameOn = false;
   timer = 450;
   tickTime = 60;
   fallingSpeed = 0.2;
   level = 0;
   points = 0;
   itch = 0;
   itchForGameOver = 100000;
   maxItchPerBite = 100;
   willMosqAppearCounter = 100;
   appearenceRate = willMosqAppearCounter;
   nextWaveAt = 200;
   totalMosquitos = 0;
   movingMosquitos = 0;
   movingMosquitosArray = new Array();
   maxSpeed = 4;
   minSpeed = 2;
   directionChangeRate = 100;
   currentVolume = 100;
   biteArray = new Array();
}
function u_fInitSounds()
{
   loudSlapSnd = new Sound(this);
   loudSlapSnd.attachSound("hit_spider");
   smallBuzzSnd = new Sound(this);
   smallBuzzSnd.attachSound("spider_walking_loop");
   normalSlapSnd = new Sound(this);
   normalSlapSnd.attachSound("hit_spider");
   scratchSnd = new Sound(this);
   scratchSnd.attachSound("scratchSound");
   sndClick = new Sound(this);
   sndClick.attachSound("Button_Click");
   sndTimerWarning = new Sound(this);
   sndTimerWarning.attachSound("Timer_Warning");
   gulpSnd = new Sound(this);
   gulpSnd.attachSound("hit_spider");
   gulpSnd.start();
}
function u_fPreopenOptions()
{
   mcOptions.setBoard2d(blnLayout2d);
   mcOptions.setAnimation(blnAnimation);
}
function u_fChangeOptions()
{
   blnAnimation = mcOptions.blnAnimation;
   if(blnLayout2d != mcOptions.blnLayout2d)
   {
      blnLayout2d = mcOptions.blnLayout2d;
      fChangeLayout();
   }
}
function u_fGameOver(a_winnerid, a_reason)
{
   blnGameOn = false;
   Mouse.show();
   _parent.gameOver(points);
}
function u_fInitPracticeGame() /*: 3 */
{
   if(g_blnStandAloneGame)
   {
      g_objUser.blnActive = true;
      g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
      numTotalTime = 600;
      mcTimer.setTimer(numTotalTime);
      u_fInitGame();
      mcAvatar.setScore(0);
   }
   else
   {
      g_objSAOptions.addItem("Time Limit", "1", "integernumeric", "normal", new Array({name: "MinValue", value: 1}, {name: "MaxValue", value: 10}));
      g_objSAOptions.addItem("Game Number", "1", "randomseed", "hidden", new Array({name: "MinValue", value: 1}, {name: "MaxValue", value: 256000}));
   }
}
function u_fXMLPracticeOptions(a_xmlPacket)
{
}
function u_fRemoveGameClips()
{
   mcError.removeMovieClip();
   mcGameOver.removeMovieClip();
   mcResign.removeMovieClip();
   mcHelp.removeMovieClip();
   mcGameEndBack.removeMovieClip();
   if(mcGameEnd != undefined)
   {
      unloadMovie(mcGameEnd);
      mcGameEnd.removeMovieClip();
   }
}
