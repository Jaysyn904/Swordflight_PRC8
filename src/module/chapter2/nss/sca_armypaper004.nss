void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_evilarmy");
 object oMod=GetModule();

 GiveXPToCreature(oPC,nXP);
 CreateItemOnObject("swampmap001",oPC);
 SetLocalInt(oMod,"MAINQUEST",2);
 SetLocalInt(oMod,"MMORCQUEST",4);
 AddJournalQuestEntry("j_orcmtn",4,oPC);
 AddJournalQuestEntry("j_evilarmy",4,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
