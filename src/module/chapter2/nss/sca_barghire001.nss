//script for hiring a henchman.

#include "s_library002"

void main()
{
 SetPlotFlag(OBJECT_SELF, FALSE);
 SetImmortal(OBJECT_SELF, FALSE);

 object oPC=GetPCSpeaker();
 string sTag=GetTag(OBJECT_SELF);
 //object oMod=GetModule();
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDTAKE");

 if (GetGold(oPC) < nGold)
  {
   SpeakString("Looks like you don't actually have enough gold.");
  }

 else
  {
   TakeGoldFromCreature(nGold,oPC,TRUE);
   HireHench(oPC);
  }
}
