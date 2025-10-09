#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oArea=GetObjectByTag("ar_darkcavern005");//GetArea(OBJECT_SELF);
 object oBoatA=GetObjectByTag("wp_udark003");
 object oBoatB=GetObjectByTag("wp_udark004");
 object oBoatC=GetObjectByTag("wp_udark005");
 object oBoatD=GetObjectByTag("wp_udark006");
 location lBoatA=GetLocation(oBoatA);
 location lBoatB=GetLocation(oBoatB);
 location lBoatC=GetLocation(oBoatC);
 location lBoatD=GetLocation(oBoatD);
 int nDone=GetLocalInt(oArea,"BOATDONEONCE");

 if (sID=="001")
  {
   FadeToBlack(oPC,FADE_SPEED_FAST);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_udboat002",lBoatA);
   DelayCommand(1.0,FullJump(oPC,lBoatC));
   DelayCommand(1.75,FadeFromBlack(oPC,FADE_SPEED_SLOW));
   DestroyObject(OBJECT_SELF,2.5);
   SendMessageToPC(oPC,"You use the boat to traverse the lake.");
   SetMapPinEnabled(oBoatA,1);
   SetMapPinEnabled(oBoatB,0);
  }

 if (sID=="002")
  {
   FadeToBlack(oPC,FADE_SPEED_FAST);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_udboat001",lBoatB);
   DelayCommand(1.0,FullJump(oPC,lBoatD));
   DelayCommand(1.75,FadeFromBlack(oPC,FADE_SPEED_SLOW));
   DestroyObject(OBJECT_SELF,2.5);
   SendMessageToPC(oPC,"You use the boat to traverse the lake.");
   SetMapPinEnabled(oBoatA,0);
   SetMapPinEnabled(oBoatB,1);
  }
}
