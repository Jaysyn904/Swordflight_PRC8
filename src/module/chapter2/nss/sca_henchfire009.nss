//Fire all henchmen
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale();
 object oHomeA=GetObjectByTag("wp_jalarpt001");
 object oHomeB=GetObjectByTag("wp_talupt001");
 object oHomeC=GetObjectByTag("wp_snajpt001");
 object oJal=GetObjectByTag("jalar001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");

 if (GetIsObjectValid(oJal) && !GetIsDead(oJal) && GetAssociateType(oJal)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oJal,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oJal,ClearAllActions());
   FireHenchman(oPC,oJal);
   SetPlotFlag(oJal,TRUE);
   SetLocalInt(oJal,"PCTALK",2);
   AssignCommand(oJal,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oJal,DelayCommand(1.0,JumpToObject(oHomeA)));
  }

 if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oTalu,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oTalu,ClearAllActions());
   FireHenchman(oPC,oTalu);
   SetPlotFlag(oTalu,TRUE);
   AssignCommand(oTalu,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oTalu,DelayCommand(1.0,JumpToObject(oHomeB)));
  }

 if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oSnaj,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oSnaj,ClearAllActions());
   FireHenchman(oPC,oSnaj);
   SetPlotFlag(oSnaj,TRUE);
   AssignCommand(oSnaj,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oSnaj,DelayCommand(1.0,JumpToObject(oHomeC)));
  }

 SetModuleXPScale(5);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchmen");
}
