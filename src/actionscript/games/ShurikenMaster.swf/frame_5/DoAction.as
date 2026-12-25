function createSound(soundName)
{
   sndStuff.createEmptyMovieClip(soundName, numSounds);
   set(soundName, new Sound(eval("sndStuff." + soundName)));
   eval(soundName).attachSound(soundName);
   numSounds++;
}
function startGame(mode)
{
   gameMode = mode;
   gotoAndStop("start");
}
_global.myDarts.startGame("501");
numSounds = 1;
createSound("bullseyeSound");
createSound("throwin");
createSound("hit_board");
createSound("star_falls_off");
createSound("ninja_star_load");
createSound("strength_bar");
s;
