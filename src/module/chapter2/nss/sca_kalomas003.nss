void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_descamp");

 SendMessageToPC(oPC,"You have reported the results of your activities to Kalomas.");
 GiveXPToCreature(oPC,nXP/5);
 SetLocalInt(OBJECT_SELF,"PCTALK",5);
}
