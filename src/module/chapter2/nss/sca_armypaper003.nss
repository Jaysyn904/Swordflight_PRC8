void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_evilarmy");
 object oMod=GetModule();

 GiveXPToCreature(oPC,nXP/2);
 CreateItemOnObject("militarypaper001",oPC);
 SetLocalInt(oMod,"MAINQUEST",1);
 SetLocalInt(oMod,"MMORCQUEST",4);
 AddJournalQuestEntry("j_orcmtn",4,oPC);
 AddJournalQuestEntry("j_evilarmy",2,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
