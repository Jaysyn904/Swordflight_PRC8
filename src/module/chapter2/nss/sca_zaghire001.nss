//script for hiring a henchman.

#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 int nAlign=GetGoodEvilValue(oPC);

 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);

 CreateItemOnObject("zagrod001",oPC);
 HireHench(oPC);
 SendMessageToPC(oPC,"One must not be too ethical to be willing to work with such an evil entity as this.");
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }
}
