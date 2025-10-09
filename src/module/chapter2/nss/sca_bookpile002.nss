void main()
{
 object oPC=GetPCSpeaker();
 object oYnal=GetObjectByTag("ynal102");
 int nXP=GetJournalQuestExperience("j_zatlab");
 object oImpA=GetObjectByTag("zatimp101");
 object oImpB=GetObjectByTag("zatimp102");
 object oHH=GetObjectByTag("zathh101");

 CreateItemOnObject("zatbook002",oPC);
 GiveXPToCreature(oPC,nXP/4);
 SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
 SetLocalInt(oYnal,"PCTALK",4);
 AssignCommand(oImpA,JumpToObject(GetObjectByTag("wp_zatlab101")));
 AssignCommand(oImpB,JumpToObject(GetObjectByTag("wp_ynal001")));
 AssignCommand(oHH,JumpToObject(GetObjectByTag("wp_ynal002")));
}
