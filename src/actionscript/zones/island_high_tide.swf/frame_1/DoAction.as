stop();
if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false)
{
   var busy_arr = new Array({x: 138, y: 240}, {x: 138, y: 239}, {x: 137, y: 239}, {x: 137, y: 238}, {x: 137, y: 237}, {x: 137, y: 236}, {x: 137, y: 235}, {x: 133, y: 235}, {x: 133, y: 234}, {x: 133, y: 233}, {x: 133, y: 232}, {x: 133, y: 231}, {x: 133, y: 230}, {x: 132, y: 230}, {x: 132, y: 229}, {x: 131, y: 229}, {x: 131, y: 228}, {x: 130, y: 228}, {x: 130, y: 227}, {x: 130, y: 226}, {x: 130, y: 225});
   var grid_mc = _parent._parent.grid_mc;
   for(var i = 0; i < busy_arr.length; i++)
   {
      this.grid_mc.setNodeBusy(busy_arr[i], null, null, true);
   }
}
