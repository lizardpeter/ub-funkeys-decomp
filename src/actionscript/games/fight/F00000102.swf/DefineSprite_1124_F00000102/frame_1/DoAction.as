function play_fx(id)
{
   sound_lev++;
   sound_lev %= 10;
   createEmptyMovieClip("fx_" + id, 1000000 + sound_lev);
   root["fx_" + id] = new Sound(this["fx_" + id]);
   root["fx_" + id].attachSound(id);
   root["fx_" + id].start();
   sound_state = "remove";
   sound_on = id;
}
function stop_fx()
{
   if(sound_state == "remove")
   {
      root["fx_" + sound_on].stop();
   }
}
stop();
sound_lev = 0;
