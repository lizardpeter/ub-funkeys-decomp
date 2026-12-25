function gamePause(__flag)
{
   __flag ? Main.pauseGame(true) : Main.pauseGame(false);
}
stop();
var main = new Main();
