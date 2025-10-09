void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nXP=GetJournalQuestExperience("j_calimreturn");
 int nReward=(nXP/2)+(20000/nLevel);

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",7);
}
