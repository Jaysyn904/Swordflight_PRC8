#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));
 object oArea=GetArea(OBJECT_SELF);
 object oWardA=GetItemPossessedBy(oPC,"rqward001");
 object oWardB=GetItemPossessedBy(oPC,"rqward002");
 object oWardC=GetItemPossessedBy(oPC,"rqward003");
 object oWardD=GetItemPossessedBy(oPC,"rqward004");

 if (GetIsObjectValid(oWardA) && GetIsObjectValid(oWardB) && GetIsObjectValid(oWardC)&& GetIsObjectValid(oWardD))
  {
   FullJump(oPC,lDest);
   SetLocalInt(OBJECT_SELF,"WARDDONE",TRUE);
   DestroyObject(oWardA,0.1);
   DestroyObject(oWardB,0.1);
   DestroyObject(oWardC,0.1);
   DestroyObject(oWardD,0.1);
  }

 if (GetLocalInt(OBJECT_SELF,"WARDDONE")==TRUE)
  FullJump(oPC,lDest);

 else
  SpeakString("A field of magical force prevents you from going forward. There is no apparent way to deactivate or get past it, though the nearby sign indicates it can be passed by assembling several wardstones.");
}
