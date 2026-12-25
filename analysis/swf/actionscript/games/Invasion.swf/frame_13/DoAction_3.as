function u_fStartGame()
{
   mcTimer.startTimer();
   gamestate = 1;
   WaveEnemiesLeft = noEnemies + 10 * gamelevel / 2;
   maxEnemies = Math.floor(maxEnemies + gamelevel / 3);
   lammo = 40;
   rammo = 40;
   bsound = new Sound(this);
   bsound.attachSound("bomberflight");
   bsound.setVolume(80);
   asound = new Sound(this);
   asound.attachSound("airraid");
   asound.setVolume(80);
   g_blnGameStarted = true;
   g_blnPlayEnable = true;
   targetarray = new Array();
   targetarray.push(shipX1);
   targetarray.push(shipX2);
   targetarray.push(shipX3);
   targetarray.push(shipX4);
   targetarray.push(shipX5);
   targetarray.push(shipX6);
}
function u_fInitGame()
{
   var myScore = 0;
   mcTimer.setTimer(300);
   pmissilearray = new Array();
   enemyarray = new Array();
   exparray = new Array();
   playerscore = 0;
   gamestate = 0;
   gamelevel = 1;
   noEnemies = 9;
   WaveEnemiesLeft = noEnemies + 10 * gamelevel;
   maxEnemies = 3;
   EnemiesLeft = noEnemies;
   ymaxshoot = 450;
   xmax = 700;
   ymax = 450;
   ymaxEnemy = 480;
   xmouse = 0;
   ymouse = 0;
   missilenumber = 0;
   missilevelocity = 10;
   evelocity = 2;
   speedBooster = 0.5;
   speedUpPerLevel = 0.12;
   enemynum = 1000;
   expnum = 9000;
   cargobonus = 100;
   lammot = 10;
   rammot = 10;
   lammo = lammot / 2;
   rammo = rammot / 2;
   gametime = 120;
   lpammo = 1;
   lpfiring = false;
   llastpi = 0;
   rpammo = 1;
   rpfiring = false;
   rlastpi = 0;
   lx = 170;
   ly = 380;
   rx = 635;
   ry = 375;
   shipX1 = 105;
   shipX2 = 245;
   shipX3 = 338;
   shipX4 = 475;
   shipX5 = 565;
   shipX6 = 690;
   rightdestroyer.gotoAndStop(2);
   shipIsFiring = false;
   whatShip = 1;
   ldestroyer = 1;
   rdestroyer = 1;
   cargo1 = 1;
   cargo2 = 1;
   cargo3 = 1;
   cargo4 = 1;
   u_fInitSounds();
}
function u_fInitSounds()
{
   var _loc1_ = this;
   sndClick = new Sound(_loc1_);
   sndClick.attachSound("Button_Click");
   sndTimerWarning = new Sound(_loc1_);
   sndTimerWarning.attachSound("Timer_Warning");
   player_death = new Sound(_loc1_);
   player_death.attachSound("player_death");
   bonusHit = new Sound(_loc1_);
   bonusHit.attachSound("SPARKLE");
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
function u_fInitPracticeGame()
{
   u_fInitGame();
}
