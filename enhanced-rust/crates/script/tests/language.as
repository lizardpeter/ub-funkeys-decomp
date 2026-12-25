// What the interpreter must do. language.rs runs it; tests/language.py turns it into byte code.
var count = 0;
function check(name, got, wanted)
{
   count++;
   if(got !== wanted)
   {
      trace("WRONG " + name + ": " + got + " and not " + wanted);
   }
}
// ---- values ----
check("sum", 1 + 2, 3);
check("text sum", "1" + 2, "12");
check("minus", "5" - 2, 3);
check("undefined text", "a" + undefined, "aundefined");
check("loose", "1" == 1, true);
check("null", null == undefined, true);
check("null strict", null === undefined, false);
check("nan", isNaN(undefined + 1), true);
check("division", 1 / 0, Infinity);
check("shift", -1 >>> 28, 15);
check("typeof", typeof [] + typeof "" + typeof 1 + typeof null + typeof undefined + typeof this, "objectstringnumbernullundefinedmovieclip");
check("text compare", "10" < "9", true);
check("number compare", 10 < 9, false);
// ---- flow ----
var out = "";
for(var i = 0; i < 6; i++)
{
   if(i == 1)
   {
      continue;
   }
   if(i == 4)
   {
      break;
   }
   switch(i)
   {
      case 0:
         out += "zero";
         break;
      case 2:
         out += "two";
      case 3:
         out += "-";
         break;
      default:
         out += "other";
   }
}
check("switch", out, "zerotwo--");
out = "";
var o = {a: 1, b: 2, c: 3};
o.d = 4;
for(var n in o)
{
   out += n;
}
check("for in", out, "dabc");
// ---- functions ----
function outer(a)
{
   var b = 10;
   return function(c)
   {
      b += c;
      return a + b;
   };
}
var add = outer(1);
add(5);
check("closure", add(5), 21);
check("arguments", (function()
{
   return arguments.length + arguments[1];
})(1, 2, 3), 5);
check("apply", Math.max.apply(null, [3, 9, 4]), 9);
check("call", (function(x)
{
   return this.k + x;
}).call({k: 5}, 6), 11);
// ---- classes ----
function Animal(name)
{
   this.name = name;
}
Animal.prototype.speak = function()
{
   return this.name + " makes a sound";
};
Animal.prototype.kind = "animal";
function Dog(name)
{
   super(name);
   this.legs = 4;
}
Dog.prototype = new Animal();
Dog.prototype.speak = function()
{
   return super.speak() + ": woof";
};
var d = new Dog("Rex");
check("super method", d.speak(), "Rex makes a sound: woof");
check("instanceof", d instanceof Animal, true);
check("inherited", d.kind, "animal");
var holder = {hidden: 1};
holder.addProperty("twice", function()
{
   return this.hidden * 2;
}, function(v)
{
   this.hidden = v / 2;
});
holder.twice = 10;
check("setter", holder.hidden, 5);
holder.hidden = 7;
check("getter", holder.twice, 14);
holder.watch("w", function(name, before, now, extra)
{
   return now + extra;
}, 100);
holder.w = 1;
check("watch", holder.w, 101);
// ---- text ----
var s = "Funkeystown";
check("length", s.length, 11);
check("charAt", s.charAt(3), "k");
check("indexOf", s.indexOf("town"), 7);
check("lastIndexOf", s.lastIndexOf("n"), 10);
check("substr", s.substr(-4, 2), "to");
check("substring", s.substring(6, 0), "Funkey");
check("slice", s.slice(-4), "town");
check("split", s.split("n").join("N"), "FuNkeystowN");
check("case", s.toUpperCase() + s.toLowerCase(), "FUNKEYSTOWNfunkeystown");
check("codes", String.fromCharCode(85, 46, 66), "U.B");
check("escape", escape("a b&\u00e9"), "a%20b%26%C3%A9");
check("unescape", unescape("a%20b%26"), "a b&");
// ---- numbers ----
check("parseInt", parseInt("0x1F") + parseInt("12px") + parseInt("11", 2), 46);
check("parseFloat", parseFloat("2.5kg"), 2.5);
check("base", (255).toString(16), "ff");
check("round", Math.round(-2.5) + Math.round(2.5), 1);
check("tenths", String(0.1 + 0.2), "0.3");
// ---- arrays ----
var a = [5, 3, 10, 1];
check("sort as text", a.sort().join(), "1,10,3,5");
check("sort as numbers", a.sort(Array.NUMERIC).join(), "1,3,5,10");
check("sort by function", a.sort(function(x, y)
{
   return y - x;
}).join(), "10,5,3,1");
check("splice", a.splice(1, 2, "x", "y", "z").join() + "|" + a.join(), "5,3|10,x,y,z,1");
check("push", a.push(7) + a.pop() + a.shift() + a.unshift(0), 28);
check("slice of", a.slice(1, -1).join(""), "xyz");
var people = [{n: "b", age: 2}, {n: "a", age: 2}, {n: "c", age: 1}];
people.sortOn(["age", "n"], [Array.NUMERIC, 0]);
check("sortOn", people[0].n + people[1].n + people[2].n, "cab");
a = [];
a[3] = 1;
check("grows", a.length, 4);
a.length = 1;
check("shrinks", a.length, 1);
// ---- xml ----
var x = new XML("<?xml version=\"1.0\"?><r a=\"1 &amp; 2\"><c/>text<c n='2'><d/></c></r>");
check("xml status", x.status, 0);
check("xml attribute", x.firstChild.attributes.a, "1 & 2");
check("xml children", x.firstChild.childNodes.length, 3);
check("xml text", x.firstChild.childNodes[1].nodeValue, "text");
check("xml sibling", x.firstChild.firstChild.nextSibling.nextSibling.attributes.n, "2");
check("xml out", x.firstChild.toString(), "<r a=\"1 &amp; 2\"><c />text<c n=\"2\"><d /></c></r>");
x.firstChild.childNodes[0].removeNode();
check("xml removed", x.firstChild.childNodes.length, 2);
var copy = x.firstChild.cloneNode(true);
copy.appendChild(x.createElement("e"));
check("xml copy", copy.lastChild.nodeName + x.firstChild.childNodes.length, "e2");
check("xml damaged", new XML("<a><b></a>").status, -9);
// ---- dates ----
var t = new Date(2008, 1, 29, 13, 5);
check("date", t.getFullYear() + "/" + t.getMonth() + "/" + t.getDate() + " " + t.getDay() + " " + t.getHours(), "2008/1/29 5 13");
t.setMonth(12);
check("date over", t.getFullYear() + "/" + t.getMonth(), "2009/0");
// ---- clips ----
var m = this.createEmptyMovieClip("m", 5);
m._x = 10.13;
m._xscale = -50;
m._rotation = 270;
check("place", m._x, 10.1);
check("scale", m._xscale, -50);
check("turn", m._rotation, -90);
check("path", String(m), "_level0.m");
check("found", this.m === m, true);
m.beginFill(16711680);
m.lineTo(20, 0);
m.lineTo(20, 10);
m.lineTo(0, 10);
m.lineTo(0, 0);
m.endFill();
m._rotation = 0;
m._xscale = 100;
check("width", m._width, 20);
m._width = 40;
check("stretched", m._xscale, 200);
check("hit", m.hitTest(30, 5, true), true);
check("missed", m.hitTest(60, 5, true), false);
var p = {x: 20.1, y: 0};
m.globalToLocal(p);
check("local", p.x, 5);
check("depth", m.getDepth() + this.getNextHighestDepth(), 11);
m.swapDepths(9);
check("swapped", this.getInstanceAtDepth(9) === m, true);
m.kept = 3;
m.removeMovieClip();
check("gone", this.getInstanceAtDepth(9), undefined);
check("gone text", String(m), "");
var f = this.createTextField("f", 1, 0, 0, 100, 20);
f.text = "one\ntwo";
check("field", f.text.length + f._width, 107);
f.htmlText = "<b>x</b>";
f.html = true;
f.htmlText = "<b>x</b>&amp;";
check("html", f.text, "x&");
check("format", f.getTextFormat(0).bold, true);
with(m)
{
   out = "with";
}
check("with", out, "with");
check("eval", eval("holder.hidden"), 7);
setTimeout(function()
{
   check("later", true, true);
   trace("DONE " + count);
}, 100);
