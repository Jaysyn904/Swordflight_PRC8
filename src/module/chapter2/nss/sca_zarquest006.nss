void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_zartrain");

 GiveXPToCreature(oPC,nXP/5);
 SetLocalInt(GetModule(),"SWRTARANAREA",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
