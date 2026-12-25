stop();
if(_parent != undefined)
{
   mcMessageBack._visible = false;
   g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
   numRoundsMax = 100;
   numRounds = numRoundsMax;
   blnShowSolution = true;
   strNumberOfLetters = "6";
   numTotalTime = 300;
   mcTimer.setTimer(numTotalTime);
   var globalSound = new Sound(this);
   var gameSound = this.createEmptyMovieClip("gameSound", 1);
   u_fInitGame();
   u_fStartGame();
}
else
{
   this.attachMovie("shield", "shield", 123321);
}
