function gamePause(__flag)
{
   !__flag ? Main.pauseGame(false) : Main.pauseGame(true);
}
stop();
var main = new Main();
