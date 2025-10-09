void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_evilarmy");

 GiveGoldToCreature(oPC,1000);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(GetModule(),"GOBLINQUEST",3);
}
