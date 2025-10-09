void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 int nXP=GetJournalQuestExperience("j_haunt");

 GiveXPToCreature(oPC,nXP);
 AddJournalQuestEntry("j_haunt",7,oPC);
 DestroyObject(oSelf,1.5);
}
