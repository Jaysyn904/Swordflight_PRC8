void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_broadfoot");

 SendMessageToPC(oPC,"You have acquired some additional help on your quest.");
 GiveXPToCreature(oPC,nXP/6);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
