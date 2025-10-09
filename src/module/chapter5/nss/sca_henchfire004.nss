//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("chelys001");
 object oHenchB=GetObjectByTag("korzob001");
 object oHenchC=GetObjectByTag("broadfoot002");
 int nScale=GetModuleXPScale()-1;
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();

 if (GetAssociateType(oHenchA)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oHenchA,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oHenchA,ClearAllActions());
   FireHenchman(oPC,oHenchA);
   SetPlotFlag(oHenchA,TRUE);
   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
  }

 if (GetAssociateType(oHenchB)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oHenchB,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oHenchB,ClearAllActions());
   FireHenchman(oPC,oHenchB);
   SetPlotFlag(oHenchB,TRUE);
   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
  }

 if (GetAssociateType(oHenchC)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oHenchC,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oHenchC,ClearAllActions());
   FireHenchman(oPC,oHenchC);
   SetPlotFlag(oHenchC,TRUE);
   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
  }
}
