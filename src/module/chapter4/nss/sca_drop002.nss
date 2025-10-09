#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lDest=GetLocation(GetObjectByTag(sDest));
 object oRope=GetItemPossessedBy(oPC,"rope001");
 int nXP=25;

 if (!GetIsObjectValid(oRope))
  {
   SpeakString("You need rope.");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oRope);
   FullJump(oPC,lDest);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
