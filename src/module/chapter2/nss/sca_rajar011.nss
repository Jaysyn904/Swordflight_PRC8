void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_assassinC");
 int nDeath=GetLocalInt(GetModule(),"TGMURDERA");

 GiveGoldToCreature(oPC,3000);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(GetModule(),"TGMURDERA",0);
}
