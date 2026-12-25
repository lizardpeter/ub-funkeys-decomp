function createSound(soundName)
{
   sndClip.createEmptyMovieClip(soundName, numSounds);
   set(soundName, new Sound(eval("sndClip." + soundName)));
   eval(soundName).attachSound(soundName);
   numSounds++;
}
g_fSetGameSize(680, 630);
g_fSetGameBackgroundColor("6E7797");
mcAvatar.setRight();
createSound("player_death");
createSound("player_shoot");
createSound("player_deflect_hit");
createSound("reload");
createSound("enemy_missle_explode");
createSound("enemy_fire");
createSound("enemy_death");
