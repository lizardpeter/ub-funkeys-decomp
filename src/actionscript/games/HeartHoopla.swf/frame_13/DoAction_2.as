function createSound(soundName)
{
   sndCont.createEmptyMovieClip(soundName, numSounds);
   set(soundName, new Sound(eval("sndCont." + soundName)));
   eval(soundName).attachSound(soundName);
   numSounds++;
}
mcAvatar.setRight();
numSounds = 5;
createSound("complete_level");
createSound("bomb");
createSound("match_3");
createSound("match_4_or_more");
createSound("heart_bounce_off_bamboo");
createSound("PlateClickSound");
createSound("score_counter");
createSound("throwin");
createSound("Timer_Warning");
createSound("GameOverSound");
createSound("NextLineSound");
createSound("complete_level");
createSound("NewGameSound");
createSound("hit_no_match");
createSound("FireSound");
createSound("BombSound");
createSound("panda_climbs_rope");
createSound("score_counter");
