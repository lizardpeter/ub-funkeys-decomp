var razn = Math.abs(_root.kicker._x + _root.indexRight - _root.ballStartX);
var proc = razn * 100 / _root.ballStartX;
var x = _root.boxScale / 2 * proc / 100;
var xA = 94 * proc / 100;
_root.mouseTarget._x = _root.ballStartX - xA;
_root.mouseTarget1.gotoAndStop(25 - Math.floor(20 * ((_root.mouseSpinTarget._x - _root.ballStartX) / (_root.boxScale / 2))));
