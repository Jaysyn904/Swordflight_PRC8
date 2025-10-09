#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 location lJump=GetLocation(GetObjectByTag("wp_mfdrop001"));
 object oRope=GetItemPossessedBy(oPC,"rope001");
 int nXP=75;

 if (!GetIsObjectValid(oRope))
  {
   SpeakString("You need rope.");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oRope);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_rope001",lJump);
   FullJump(oPC,lJump);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
