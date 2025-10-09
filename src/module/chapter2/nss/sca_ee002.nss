void main()
{
 object oPC=GetPCSpeaker();
 //int nXP=GetJournalQuestExperience("j_eequest");

 SetLocalInt(OBJECT_SELF,"CLUECHECK",1);
 CreateItemOnObject("eekey001",oPC);
 GiveXPToCreature(oPC,50);
}
