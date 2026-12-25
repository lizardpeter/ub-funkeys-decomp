package org.papervision3d
{
   import org.papervision3d.core.log.PaperLogger;
   
   public class Papervision3D
   {
      
      public static var useDEGREES:Boolean = true;
      
      public static var usePERCENT:Boolean = false;
      
      public static var useRIGHTHANDED:Boolean = false;
      
      public static var NAME:String = "Papervision3D";
      
      public static var VERSION:String = "Public Beta 2.0 - Great White";
      
      public static var DATE:String = "December 3rd, 2008";
      
      public static var AUTHOR:String = "(c) 2006-2008 Copyright by Carlos Ulloa | John Grden | Ralph Hauwert | Tim Knip | Andy Zupko";
      
      public static var PAPERLOGGER:PaperLogger = PaperLogger.getInstance();
      
      public function Papervision3D()
      {
         super();
      }
   }
}

