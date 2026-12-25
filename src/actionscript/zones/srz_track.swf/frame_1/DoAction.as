function addFunkey(Void)
{
   return this.attachMovie("funkey_mc", "funkey_mc", this.getNextHighestDepth());
}
function addBot(index)
{
   return this.collision.attachMovie("funkey_mc", "bot" + index + "_mc", this.collision.getNextHighestDepth());
}
