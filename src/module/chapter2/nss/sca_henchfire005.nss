//Fire all henchmen
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale();
 object oHomeA=GetObjectByTag("wp_bargpt001");
 object oHomeB=GetObjectByTag("wp_henrogpt001");
 object oHomeC=GetObjectByTag("wp_hencastpt001");
 object oHomeD=GetObjectByTag("wp_zagpt001");
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oZag=GetObjectByTag("zagash001");

 if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oBar,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oBar,ClearAllActions());
   FireHenchman(oPC,oBar);
   SetPlotFlag(oBar,TRUE);
   AssignCommand(oBar,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oBar,DelayCommand(1.0,JumpToObject(oHomeA)));
  }

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oKel,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oKel,ClearAllActions());
   FireHenchman(oPC,oKel);
   SetPlotFlag(oKel,TRUE);
   AssignCommand(oKel,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oKel,DelayCommand(1.0,JumpToObject(oHomeB)));
  }

 if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oChel,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oChel,ClearAllActions());
   FireHenchman(oPC,oChel);
   SetPlotFlag(oChel,TRUE);
   AssignCommand(oChel,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oChel,DelayCommand(1.0,JumpToObject(oHomeB)));
  }

 if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oTalu,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oTalu,ClearAllActions());
   FireHenchman(oPC,oTalu);
   SetPlotFlag(oTalu,TRUE);
   AssignCommand(oTalu,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oTalu,DelayCommand(1.0,JumpToObject(oHomeC)));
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

 if (GetIsObjectValid(oZag) && !GetIsDead(oZag) && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oZag,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oZag,ClearAllActions());
   FireHenchman(oPC,oZag);
   SetPlotFlag(oZag,TRUE);
   AssignCommand(oZag,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oZag,DelayCommand(1.0,JumpToObject(oHomeD)));
  }

 SetModuleXPScale(5);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchmen");
}
