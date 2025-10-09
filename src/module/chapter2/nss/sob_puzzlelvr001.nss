void main()
{
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(OBJECT_SELF);
 location lSelf=GetLocation(OBJECT_SELF);
 int nRedA=GetLocalInt(oArea,"RED");
 int nYellowA=GetLocalInt(oArea,"YELLOW");
 int nBlueA=GetLocalInt(oArea,"BLUE");
 int nRedB=GetLocalInt(oSelf,"RED");
 int nYellowB=GetLocalInt(oSelf,"YELLOW");
 int nBlueB=GetLocalInt(oSelf,"BLUE");
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nRedB==TRUE)
  {
   DestroyObject(GetNearestObjectByTag("redshaft001"));
   CreateObject(OBJECT_TYPE_PLACEABLE,"yellowshaft001",lSelf);
   SetLocalInt(oSelf,"YELLOW",TRUE);
   SetLocalInt(oSelf,"RED",FALSE);
   SetLocalInt(oArea,"RED",nRedA-1);
   SetLocalInt(oArea,"YELLOW",nYellowA+1);
   SpeakString("The light surrounding this lever turns yellow.");
  }

 else if (nYellowB==TRUE)
  {
   DestroyObject(GetNearestObjectByTag("yellowshaft001"));
   CreateObject(OBJECT_TYPE_PLACEABLE,"blueshaft001",lSelf);
   SetLocalInt(oSelf,"BLUE",TRUE);
   SetLocalInt(oSelf,"YELLOW",FALSE);
   SetLocalInt(oArea,"YELLOW",nYellowA-1);
   SetLocalInt(oArea,"BLUE",nBlueA+1);
   SpeakString("The light surrounding this lever turns blue.");
  }

 else if (nBlueB==TRUE)
  {
   DestroyObject(GetNearestObjectByTag("blueshaft001"));
   SetLocalInt(oSelf,"BLUE",FALSE);
   SetLocalInt(oArea,"BLUE",nBlueA-1);
   SpeakString("The light surrounding this lever disappears.");
  }

 else
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"redshaft001",lSelf);
   SetLocalInt(oSelf,"RED",TRUE);
   SetLocalInt(oArea,"RED",nRedA+1);

   if (nDone==FALSE)
    {
     SpeakString("A red light appears around this lever.");
     SetLocalInt(oSelf,"ONCEDONE",TRUE);
    }

   else
    {
     SpeakString("The light surrounding this lever turns red.");
    }
  }

  ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
