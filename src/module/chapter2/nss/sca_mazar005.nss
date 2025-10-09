void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_mazar");

 CreateItemOnObject("mazarletter001",oPC);
 GiveGoldToCreature(oPC,150+d6());
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
