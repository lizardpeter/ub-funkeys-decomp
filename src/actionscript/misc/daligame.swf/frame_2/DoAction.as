var root = this._parent.zone_mc.root;
var select_sfx = this.attachMovie("soundfx_mc", "select_sfx", this.getNextHighestDepth());
select_sfx.init("villain_select");
var shuffle_sfx = this.attachMovie("soundfx_mc", "shuffle_sfx", this.getNextHighestDepth());
shuffle_sfx.init("villain_shuffle");
var lose_sfx = this.attachMovie("soundfx_mc", "lose_sfx", this.getNextHighestDepth());
lose_sfx.init("villain_lose");
var win_sfx = this.attachMovie("soundfx_mc", "win_sfx", this.getNextHighestDepth());
win_sfx.init("villain_win");
var music_mc = this.attachMovie("music_mc", "music_mc", this.getNextHighestDepth());
var music_data = this._parent.zone_mc.objDataSet.getMusicData("willaingame");
if(music_data != null)
{
   music_mc.init(music_data.url);
}
