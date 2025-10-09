//script for hiring a henchman.

#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 int nAlign=GetGoodEvilValue(oPC);
 object oTrig=GetNearestObjectByTag("tg_mazspeak001");
 object oPot=GetItemPossessedBy(oSelf,"NW_IT_MPOTION012");

 SetLocalString(oTrig,"MYSPEAKER","X");
 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);
 HireHench(oPC);
 SetLocalInt(oSelf,"PCTALK",1);
 SetLocalInt(oMod,"MAZARA",1);
 GiveXPToCreature(oPC,50);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
 SetItemStackSize(oPot,3);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }
}
