//Fire all henchmen
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale();
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oKel,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oKel,ClearAllActions());
   FireHenchman(oPC,oKel);
   SetPlotFlag(oKel,TRUE);
   SetModuleXPScale(nScale-2);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oChel,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oChel,ClearAllActions());
   FireHenchman(oPC,oChel);
   SetPlotFlag(oChel,TRUE);
   SetModuleXPScale(nScale-2);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
  }
}
