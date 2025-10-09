void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_rsinn");

 SendMessageToPC(oPC,"You have rescued Wally.");
 GiveXPToCreature(oPC,nXP/6);
 GiveGoldToCreature(oPC,100);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
