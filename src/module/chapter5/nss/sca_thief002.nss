void main()
{
 object oPC=GetPCSpeaker();
 object oThiefA=GetObjectByTag("thiefshadow101");
 object oThiefB=GetObjectByTag("thiefshadow102");
 object oThiefC=GetObjectByTag("thiefshadow103");
 object oThiefD=GetObjectByTag("thiefshadow104");
 object oThiefE=GetObjectByTag("thiefshadow105");
 object oThiefF=GetObjectByTag("thiefshadow106");
 object oDoor=GetObjectByTag("dr_rogquest021");
 object oDepart=GetObjectByTag("dr_rogquest013");
 int nXP=GetJournalQuestExperience("j_BountyF");
 int nReward=nXP+300;

 SetLocked(oDoor,FALSE);
 AddJournalQuestEntry("j_BountyF",2,oPC);
 SendMessageToPC(oPC,"You achieved a peaceful resolution with the Shadow Thieves.");
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(GetModule(),"STHIEFHUNT",2);
 AssignCommand(oThiefA,ActionMoveToObject(oDepart));
 AssignCommand(oThiefB,ActionMoveToObject(oDepart));
 AssignCommand(oThiefC,ActionMoveToObject(oDepart));
 AssignCommand(oThiefD,ActionMoveToObject(oDepart));
 AssignCommand(oThiefE,ActionMoveToObject(oDepart));
 AssignCommand(oThiefF,ActionMoveToObject(oDepart));
 DestroyObject(oThiefA,4.0);
 DestroyObject(oThiefB,4.0);
 DestroyObject(oThiefC,4.0);
 DestroyObject(oThiefD,4.0);
 DestroyObject(oThiefE,4.0);
 DestroyObject(oThiefF,4.0);
 DelayCommand(3.0,AssignCommand(oDoor,ActionOpenDoor(oDoor)));
}
