_quality = "BEST";
stop();
timer.numTaskInterval = 10;
timer.timesRunOut = function()
{
   clock.pendulum.stop();
   Game.gameOver();
};
timer.doTask = function()
{
   Game.decreasePrices();
};
var Player = new CPlayer();
var Boat = new CBoat();
var Game = new CGame(this);
Game.beginNextRound();
