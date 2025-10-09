void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_monk");

 SendMessageToPC(oPC,"You have found Master Iram.");
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
