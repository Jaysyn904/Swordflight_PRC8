void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_pirateB");

 SendMessageToPC(oPC,"You have assisted the initial assault on the pirates and contributed to its victorious result.");
 GiveXPToCreature(oPC,nXP/4);
 SetLocalFloat(GetModule(),"MAINQUEST",1.2);
 SetLocalInt(OBJECT_SELF,"PCTALK",6);
}
