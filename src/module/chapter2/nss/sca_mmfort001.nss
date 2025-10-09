void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_evilarmy");

 SendMessageToPC(oPC,"You have reported to the fort's commander.");
 GiveXPToCreature(oPC,nXP/5);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
