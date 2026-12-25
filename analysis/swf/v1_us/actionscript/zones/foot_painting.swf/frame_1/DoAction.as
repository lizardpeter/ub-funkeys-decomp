function initialize()
{
   ani_lables_array.left_down = 1;
   ani_lables_array.left = 5;
   ani_lables_array.left_up = 10;
   ani_lables_array.up = 15;
   ani_lables_array.right_up = 20;
   ani_lables_array.right = 25;
   ani_lables_array.right_down = 30;
   ani_lables_array.down = 35;
   green_mc.busy = new Array({x:49,y:15},{x:49,y:14},{x:50,y:14},{x:50,y:15});
   blue_mc.busy = new Array({x:53,y:12});
   yellow_mc.busy = new Array({x:56,y:10},{x:56,y:11},{x:57,y:10},{x:57,y:11});
   orange_mc.busy = new Array({x:59,y:11},{x:59,y:12},{x:60,y:11},{x:60,y:12});
   green_mc.num_color = 1;
   blue_mc.num_color = 5;
   yellow_mc.num_color = 10;
   orange_mc.num_color = 15;
   var _loc5_ = grid_mc.getNodeAtCrd({x:_parent._x + 160,y:_parent._y + 25});
   var _loc3_ = 0;
   var _loc4_;
   var _loc2_;
   while(_loc3_ < movie_arr.length)
   {
      _loc4_ = movie_arr[_loc3_].busy;
      _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         addEvent(movie_arr[_loc3_],_loc4_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
}
function onHasCome(__mc, __node)
{
   __mc.play();
   current_color = __mc.num_color;
   setTimeout(this,"addEvent",100,__mc,__node);
   setTimeout(this,"stopDraw",30000,__mc,__node);
   owner.fp_distraction = this;
}
function addEvent(__mc, __node)
{
   owner.addEventForNode({node:__node,owner:this,method:"onHasCome",arg:[__mc,__node]});
}
function drawPath()
{
   step++;
   if(step >= 5)
   {
      addNewPath();
      step = 0;
   }
}
function stopDraw()
{
   owner.fp_distraction = null;
   grid_mc.bittyPath_mc.removeMovieClip();
   step = 0;
   count = 0;
   current_color = null;
}
function addNewPath()
{
   var _loc2_ = grid_mc.bittyPath_mc;
   if(_loc2_ == null)
   {
      _loc2_ = grid_mc.createEmptyMovieClip("bittyPath_mc",15);
   }
   var _loc1_ = _loc2_.attachMovie("path_mc","path_mc" + count.toString(),count);
   _loc1_._x = bitty_mc._x - grid_mc._x;
   _loc1_._y = bitty_mc._y - grid_mc._y;
   _loc1_.color_mc.gotoAndStop(current_color);
   switch(bitty_mc.sAniLable)
   {
      case "left":
         _loc1_._x += 5;
         _loc1_._y -= 5;
         _loc1_.color_mc._rotation = 45;
         break;
      case "left_up":
         _loc1_._x += 20;
         _loc1_._y -= 5;
         _loc1_.color_mc._rotation = 90;
         break;
      case "up":
         _loc1_._x += 25;
         _loc1_._y += 5;
         _loc1_.color_mc._rotation = 135;
         break;
      case "right_up":
         _loc1_._x += 20;
         _loc1_._y += 20;
         _loc1_.color_mc._rotation = 180;
         break;
      case "right":
         _loc1_._y += 20;
         _loc1_.color_mc._rotation = 225;
         break;
      case "right_down":
         _loc1_._y += 20;
         _loc1_.color_mc._rotation = 270;
         break;
      case "down":
         _loc1_._x -= 5;
         _loc1_.color_mc._rotation = 315;
   }
   count++;
}
function getBusy(n_x, n_y)
{
   var _loc2_ = grid_mc.getNodeAtCrd({x:_parent._x,y:_parent._y});
   _loc2_.x += n_x;
   _loc2_.y += n_y;
   return _loc2_;
}
var owner = this._parent._parent;
var grid_mc = owner.grid_mc;
var bitty_mc = owner.bitty_mc;
var step = 0;
var count = 0;
var current_color;
var ani_lables_array = new Array();
var movie_arr = new Array(green_mc,blue_mc,yellow_mc,orange_mc);
initialize();
