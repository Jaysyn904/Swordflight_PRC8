void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_tyrshrine");

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AddJournalQuestEntry("j_tyrshrine",2,oPC);
 GiveXPToCreature(oPC,nXP);
}
