#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("broadfoot001");
 object oHenchB=GetObjectByTag("broadfoot002");
 int nXP=GetJournalQuestExperience("j_broadfoot");

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oHenchA,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oHenchA,ClearAllActions());
   FireHenchman(oPC,oHenchA);
   SetPlotFlag(oHenchA,TRUE);
   SetLocalInt(oHenchA,"PCTALK",3);
  }

 if (GetAssociateType(oHenchB) == ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oHenchB,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oHenchB,ClearAllActions());
   FireHenchman(oPC,oHenchB);
   SetPlotFlag(oHenchB,TRUE);
   SetLocalInt(oHenchB,"PCTALK",3);
  }

 if (GetAssociateType(GetObjectByTag("zarala001")) == ASSOCIATE_TYPE_HENCHMAN)
  SetModuleXPScale(7);

 else
  SetModuleXPScale(5);

 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 GiveXPToCreature(oPC,nXP/6);
 SendMessageToPC(oPC,"You have parted ways with Brego and Brena.");
}
