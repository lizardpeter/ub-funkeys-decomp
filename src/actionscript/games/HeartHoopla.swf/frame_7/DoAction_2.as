function Vector2d(ax, ay)
{
   this.x = ax;
   this.y = ay;
}
function Add(v1, v2)
{
   return new Vector2d(v1.x + v2.x, v1.y + v2.y);
}
function Sub(v1, v2)
{
   return new Vector2d(v1.x - v2.x, v1.y - v2.y);
}
function Nrm(v)
{
   var _loc1_ = v;
   return Math.sqrt(_loc1_.x * _loc1_.x + _loc1_.y * _loc1_.y);
}
function Normz(v)
{
   var _loc1_ = v;
   return new Vector2d(_loc1_.x / nrm(_loc1_), _loc1_.y / nrm(_loc1_));
}
function Mul(num, v)
{
   return new Vector2d(num * v.x, num * v.y);
}
function Scal(v1, v2)
{
   return v1.x * v2.x + v1.y * v2.y;
}
function RtoD(x)
{
   return x * 180 / 3.141592653589793;
}
function DtoR(x)
{
   return x * 3.141592653589793 / 180;
}
g_strGameVersion = "v 0.001";
var numGameWidth = 600;
var numGameHeight = 450;
var messageDepth = 50000;
var record_table_script_url = "rt.jsp";
var currentPreview = "";
var dt = 0.03333333333333333;
var finalRow = 11;
var numOriginalSeed = 0;
var blnGameStart;
var numColors = 6;
var ball_speed = 600;
var one_pnts = 10;
var pointsPerEgg = 0;
var diameter = 30;
var q_diameter = diameter * diameter;
var square = 32;
var n_rows = 20;
var n_columns = 10;
var c_n_rows = 8;
var pnts = 0;
var id;
var wnd_state = new Boolean();
var cur_frm = 0;
var tail = new Vector2d(_global.myPandaGame.arw._x, _global.myPandaGame.arw._y);
var a = new Array(n_rows);
var st = new Array(n_rows + 1);
var ready_id = null;
var ready_col = null;
var next_id = null;
var next_col = null;
var rolling = new Object();
var state = new Boolean();
var max_try = 5;
var cur_try = 0;
var pnts = 0;
var gameover_v = new Boolean();
var gameover_v = false;
var bombDel_y = new Array(0, 0, 0, 0, 0, 0, -1, -1, -1, -1, -1, -1, -2, -2, -2, -2, -2, -3, -3, -3, -3, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3);
var bombDel_x1 = new Array(-1, 1, -2, 2, -3, 3, 0, -1, -2, -3, 1, 2, 0, -1, -2, 1, 2, 0, -1, -2, 1, 0, -1, -2, -3, 1, 2, 0, -1, -2, 1, 2, 0, -1, -2, 1);
var bombDel_x2 = new Array(-1, 1, -2, 2, -3, 3, 0, -1, -2, 1, 2, 3, 0, -1, -2, 1, 2, 0, -1, 1, 2, 0, -1, -2, 1, 2, 3, 0, -1, -2, 1, 2, 0, -1, 1, 2);
var bombBorder_y = new Array(-4, -4, -4, -4, -4, -3, -3, -2, -2, -1, -1, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 4, 4, 4);
var bombBorder_x1 = new Array(-2, -1, 0, 1, 2, -3, 2, -3, 3, -4, 3, -4, 4, -4, 3, -3, 3, -3, 2, -2, -1, 0, 1, 2);
var bombBorder_x2 = new Array(-2, -1, 0, 1, 2, -2, 3, -3, 3, -3, 4, -4, 4, -3, 4, -3, 3, -2, 3, -2, -1, 0, 1, 2);
var toDestr = new Array();
var brd = new Array();
var tmp = new Array();
var bb1 = new Boolean();
var bb2 = new Boolean();
var bb3 = new Boolean();
var bombLoaded = new Boolean();
var current_level = 1;
