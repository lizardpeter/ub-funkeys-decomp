mcQuitDialog._visible = false;
pauseWnd._visible = false;
_global.myPrettyPonyGame._quality = "BEST";
total_shot = 0;
popal_shot = 0;
num_level = 0;
initStartVars();
num_shot = 50;
num_shot_ok = 0;
myT_arr = new Array();
stop();
leaveGame_btn.onRelease = leave_game;
help_btn.onRelease = help;
alien_move_s = new Sound(_global.myPrettyPonyGame);
babah_s = new Sound(_global.myPrettyPonyGame);
dead_alien_s = new Sound(_global.myPrettyPonyGame);
fire_fighter_s = new Sound(_global.myPrettyPonyGame);
fire_ufo_alien_s = new Sound(_global.myPrettyPonyGame);
the_end_s = new Sound(_global.myPrettyPonyGame);
babah_s = new Sound(_global.myPrettyPonyGame);
sheildDown = new Sound(_global.myPrettyPonyGame);
playerRegenerate = new Sound(_global.myPrettyPonygame);
babah_s.attachSound("player_death");
dead_alien_s.attachSound("enemy_death");
fire_fighter_s.attachSound("player_shoot");
sheildDown.attachSound("player_shield_down");
playerRegenerate.attachSound("player_regenerate");
height_a = 2;
height_b = 2;
height_c = 1;
width = 10;
right = new Boolean();
right = true;
down = new Boolean();
down = false;
shipCrd = new Vector2d(ship._x,ship._y);
numOfBull = 0;
gl_minutes = 0;
gl_secundes = 0;
shoot = new Boolean();
shoot = false;
ship.swapDepths(100002);
dm1.swapDepths(80000);
pauseWnd.swapDepths(100001);
bulletsM = new Array();
bulletsA = new Array();
lives = 3;
tID2 = _setInterval(bullets,20);
monstersDepth = 90000;
bulletDepth = 1;
ufo_flag = false;
leftSide = 0;
bottom = height_a + height_b + height_c;
monsterCounter_1 = new Array(height_a + height_b + height_c);
STOP = new Boolean();
STOP = false;
buffer = 20;
fighter_die = new Boolean();
fighter_die = false;
mcLife.swapDepths(90005);
inter.swapDepths(90000);
mcSoundOffOn.swapDepths(911111);
alien = new Array();
blnPlayTimer = false;
g_blnGameOver = false;
i = 0;
while(i < matrix.length)
{
   matrix[i] = new Array(height_a + height_b + height_c);
   i++;
}
monstersKilled = 0;
depth = 0;
l = 5;
d = 2;
restart(0);
cnt_dwn = 0;
someListiner = new Object();
Key.addListener(someListiner);
add_l_sc = 1500;
add_l = 0;
showIcons = function()
{
   var i = 0;
   while(i < width)
   {
      j = 0;
      while(j < height_a + height_b + height_c)
      {
         eval("dm1.m" + i * 100 + j)._visible = true;
         j++;
      }
      i++;
   }
};
_global.myPrettyPonyGame.onEnterFrame = function()
{
   if(!notRun)
   {
      showIcons();
      notRun = true;
   }
   synhronize_1();
   synhronize_2();
   synhronize_3();
   synhronize_4();
   if(STOP)
   {
      return undefined;
   }
   if(pauseF)
   {
      return undefined;
   }
   if(fighter_die)
   {
      return undefined;
   }
   if(Key.isDown(37))
   {
      if(shipCrd.x > 37)
      {
         shipCrd.x -= shipSpeed + 2.5;
      }
   }
   if(Key.isDown(39))
   {
      if(shipCrd.x < 750)
      {
         shipCrd.x += shipSpeed + 2.5;
      }
   }
   if(Key.isDown(32))
   {
      if(!spaceisDown)
      {
         spaceisDown = true;
         _global.myPrettyPonyGame.mc_t.gotoAndPlay(1);
         cnt_dwn++;
         bln_fire = true;
         _global.myPrettyPonyGame.fire();
      }
   }
   someListiner.onKeyUp = function()
   {
      Key.getAscii();
      if(Key.getAscii() == 32)
      {
         spaceisDown = false;
      }
   };
};
