#include "x0_i0_henchman"

void main()
{
 object oPC=GetEnteringObject();
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oShield=GetItemPossessedBy(oChel,"chelshield001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nLevel=GetHitDice(oPC);
 int nXP=1000/nLevel;

 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetLocalInt(oChel,"NORAISE")==TRUE && !GetIsEnemy(oPC,oChel))
  {
   SetIsTemporaryEnemy(oPC,oChel);
  }

 if (nDone==FALSE)
  {
   AddJournalQuestEntry("j_ilmtA",4,oPC);
   GiveXPToCreature(oPC,nXP);
   SendMessageToPC(oPC,"You have gained access to the headquarters of the Titan Gang.");
   LevelHenchmanUpTo(oKel,8,CLASS_TYPE_PALADIN,40,PACKAGE_NPC_ROGUE,PACKAGE_NPC_ARIBETH_PALADIN);
   LevelHenchmanUpTo(oChel,9,CLASS_TYPE_BLACKGUARD,30,PACKAGE_NPC_ROGUE,PACKAGE_NPC_ARIBETH_BLACKGUARD);
   DelayCommand(3.0,AssignCommand(oChel,ActionEquipItem(oShield,INVENTORY_SLOT_LEFTHAND)));
   DelayCommand(4.0,SetLocalInt(oChel,"X0_L_LEVELRULES",0));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
