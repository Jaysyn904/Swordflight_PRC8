void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_zarpt001");
 int nXP=GetJournalQuestExperience("j_zefsword");
 object oDoor=GetObjectByTag("dr_finaldoor002");

 SetModuleXPScale(7);
 AssignCommand(oDoor,ActionCloseDoor(oDoor));
 SetLocked(oDoor,TRUE);
 SetLocalInt(GetModule(),"MAINQUEST",5);
 AddJournalQuestEntry("j_zefsword",5,oPC);
 GiveXPToCreature(oPC,nXP);
 AssignCommand(oPC,JumpToObject(oJump));
 SetLocalInt(OBJECT_SELF,"PCTALK",7);
}
