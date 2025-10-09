//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-1;
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();

 SetLocalInt(OBJECT_SELF,"X2_HENCH_STEALTH_MODE",0);
 ClearAllActions();
 FireHenchman(oPC);
 SetPlotFlag(OBJECT_SELF,TRUE);

 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");

 if (sTag=="zarala001")
  {
   SetLocalInt(oMod,"ZARALA",FALSE);
  }
}
