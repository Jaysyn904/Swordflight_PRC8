#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("hrangarak001");
 object oHenchB=GetObjectByTag("gunkruzelle001");

 if (GetAssociateType(oHenchA)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oHenchA,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oHenchA,ClearAllActions());
   FireHenchman(oPC,oHenchA);
   SetPlotFlag(oHenchA,TRUE);
   SetLocalInt(oHenchA,"ORCLEAVE",TRUE);
  }

 if (GetAssociateType(oHenchB)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oHenchB,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oHenchB,ClearAllActions());
   FireHenchman(oPC,oHenchB);
   SetPlotFlag(oHenchB,TRUE);
   SetLocalInt(oHenchB,"ORCLEAVE",TRUE);
  }

 SetModuleXPScale(5);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
}
