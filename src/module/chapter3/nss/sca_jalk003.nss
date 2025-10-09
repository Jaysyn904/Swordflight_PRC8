void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_yuanti");

 GiveXPToCreature(oPC,nXP/6);
 SendMessageToPC(oPC,"You have learned more of what the Yuan-Ti's plan.");
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
