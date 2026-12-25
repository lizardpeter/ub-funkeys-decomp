package org.papervision3d.typography
{
   import org.papervision3d.core.proto.MaterialObject3D;
   import org.papervision3d.materials.special.Letter3DMaterial;
   import org.papervision3d.objects.DisplayObject3D;
   import org.papervision3d.objects.special.VectorShape3D;
   
   public class Text3D extends VectorShape3D
   {
      
      private var _align:String = "center";
      
      protected var _text:String;
      
      public var letters:Array;
      
      public var font:Font3D;
      
      private var _letterSpacing:Number = 0;
      
      private var _lineHeight:Number = 0;
      
      private var _lineSpacing:Number = 0;
      
      public var lines:Array;
      
      public function Text3D(text:String, font:Font3D, material:MaterialObject3D, name:String = null)
      {
         super(material,null,name);
         this.material = material;
         this.font = font;
         _text = text.replace(/\r/gi,"\n");
         _lineHeight = font.height + _lineSpacing;
         createLetters(material);
         alignLetters();
      }
      
      public function get align() : String
      {
         return _align;
      }
      
      private function alignLetters() : void
      {
         var letter:Letter3D = null;
         var prevLetter:Letter3D = null;
         var lineLetters:Array = null;
         var first:Letter3D = null;
         var last:Letter3D = null;
         var tx:Number = NaN;
         var j:int = 0;
         var currY:Number = 0;
         for(var i:int = 0; i < lines.length; i++)
         {
            lineLetters = lines[i];
            currY = i * -_lineHeight;
            first = lineLetters[0];
            last = lineLetters[lineLetters.length - 1];
            for(j = 0; j < lineLetters.length; j++)
            {
               letter = lineLetters[j];
               letter.x = j > 0 ? prevLetter.x + (prevLetter.width / 2 + letter.width / 2) + _letterSpacing : letter.width / 2;
               letter.y = currY;
               prevLetter = letter;
            }
            if(align == "center" && Boolean(last))
            {
               tx = (last.x + last.width / 2) / 2;
               for(j = 0; j < lineLetters.length; j++)
               {
                  DisplayObject3D(lineLetters[j]).x = DisplayObject3D(lineLetters[j]).x - tx;
               }
            }
            if(align == "right" && Boolean(last))
            {
               tx = last.x + last.width / 2;
               for(j = 0; j < lineLetters.length; j++)
               {
                  DisplayObject3D(lineLetters[j]).x = DisplayObject3D(lineLetters[j]).x - tx;
               }
            }
         }
      }
      
      public function set align(align:String) : void
      {
         _align = align;
         alignLetters();
      }
      
      public function set lineSpacing(lineSpacing:Number) : void
      {
         _lineSpacing = lineSpacing;
         _lineHeight = font.height + lineSpacing;
         alignLetters();
      }
      
      private function removeLetters() : void
      {
         var l:DisplayObject3D = null;
         for each(l in letters)
         {
            removeChild(l);
         }
         letters.length = 0;
         lines.length = 0;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get lineSpacing() : Number
      {
         return _lineSpacing;
      }
      
      protected function createLetters(material:MaterialObject3D) : void
      {
         var textLine:String = null;
         var letter:VectorLetter3D = null;
         var lineLetters:Array = null;
         var j:int = 0;
         var char:String = null;
         lines = [];
         letters = [];
         var textLines:Array = _text.split("\n");
         for(var i:int = 0; i < textLines.length; i++)
         {
            lineLetters = new Array();
            lines[i] = lineLetters;
            textLine = textLines[i];
            for(j = 0; j < textLine.length; j++)
            {
               char = textLine.charAt(j);
               letter = new VectorLetter3D(char,material as Letter3DMaterial,font);
               lineLetters.push(letter);
               if(char != " ")
               {
                  addChild(letter);
               }
               letters.push(letter);
            }
         }
      }
      
      public function set text(text:String) : void
      {
         _text = text.replace(/\r/gi,"\n");
         removeLetters();
         createLetters(Letter3DMaterial(material));
         alignLetters();
      }
      
      public function set letterSpacing(spacing:Number) : void
      {
         _letterSpacing = spacing;
         alignLetters();
      }
      
      public function get letterSpacing() : Number
      {
         return _letterSpacing;
      }
   }
}

