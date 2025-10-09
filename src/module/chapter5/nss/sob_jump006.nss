#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));
 object oArea=GetArea(OBJECT_SELF);
 int nDead=GetLocalInt(OBJECT_SELF,"GOLEMDEAD");
 int nActiveA=GetLocalInt(oArea,"GOLEMOFF");
 int nActiveB=GetLocalInt(OBJECT_SELF,"WARDOFF");
 object oWard=GetItemPossessedBy(oPC,"rqward005");

 if (nActiveA==FALSE && nDead==TRUE)
  SpeakString("A field of magical force prevents you from going forward. Destroying the golem has apparently made it impossible to get past, even with the wardstone.");

 else if (nActiveB==TRUE)
  FullJump(oPC,lDest);

 else if (GetIsObjectValid(oWard))
  {
   FullJump(oPC,lDest);
   SetLocalInt(OBJECT_SELF,"WARDOFF",TRUE);
   DestroyObject(oWard,0.1);
  }

 else
  SpeakString("A field of magical force prevents you from going forward. Perhaps a wardstone would help.");
}
