void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nXP=GetJournalQuestExperience("j_book");
 int nReward=nXP/3;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 //SetLocalInt(oMod,"BIGQUEST",TRUE);
 SetLocalInt(oMod,"HALFLINGBOOKQUEST",1);
 SetLocalFloat(oMod,"MAINQUEST",2.2);
}
