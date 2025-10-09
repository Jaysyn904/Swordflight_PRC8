//Fire all henchmen
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale();
 object oHome=GetObjectByTag("wp_dumppt001");
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");

 if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oBar,ClearAllActions());
   FireHenchman(oPC,oBar);
   SetPlotFlag(oBar,TRUE);
   AssignCommand(oBar,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oBar,DelayCommand(1.0,JumpToObject(oHome)));
  }

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,ClearAllActions());
   FireHenchman(oPC,oKel);
   SetPlotFlag(oKel,TRUE);
   AssignCommand(oKel,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oKel,DelayCommand(1.0,JumpToObject(oHome)));
  }

 if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oChel,ClearAllActions());
   FireHenchman(oPC,oChel);
   SetPlotFlag(oChel,TRUE);
   AssignCommand(oChel,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oChel,DelayCommand(1.0,JumpToObject(oHome)));
  }

 if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oTalu,ClearAllActions());
   FireHenchman(oPC,oTalu);
   SetPlotFlag(oTalu,TRUE);
   AssignCommand(oTalu,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oTalu,DelayCommand(1.0,JumpToObject(oHome)));
  }

 if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oSnaj,ClearAllActions());
   FireHenchman(oPC,oSnaj);
   SetPlotFlag(oSnaj,TRUE);
   AssignCommand(oSnaj,ActionMoveAwayFromObject(oPC,TRUE,5.0));
   AssignCommand(oSnaj,DelayCommand(1.0,JumpToObject(oHome)));
  }

 SetModuleXPScale(5);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchmen");
}
