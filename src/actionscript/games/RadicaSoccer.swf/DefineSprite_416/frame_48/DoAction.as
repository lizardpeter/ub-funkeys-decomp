stop();
if(_root.casScore > _root.henryScore)
{
   cRamka._visible = true;
   hRamka._visible = false;
}
else if(_root.casScore < _root.henryScore)
{
   hRamka._visible = true;
   cRamka._visible = false;
}
if(_root.connectLost)
{
   PABtn._visible = false;
}
