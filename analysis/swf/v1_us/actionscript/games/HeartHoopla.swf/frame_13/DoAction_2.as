function createSound(soundName)
{
   soundClip.createEmptyMovieClip(soundName,numSounds);
   set(soundName,new Sound(eval("soundClip." + soundName)));
   eval(soundName).attachSound(soundName);
   numSounds++;
}
mcAvatar.setRight();
numSounds = 1;
createSound("complete_level");
createSound("bomb");
createSound("match_3");
createSound("match_4_or_more");
createSound("score_counter");
createSound("throwin");
