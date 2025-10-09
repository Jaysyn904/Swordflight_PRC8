void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("orcuskey001",oPC);
 AddJournalQuestEntry("j_nathkar",2,oPC);
 SetLocalInt(GetModule(),"NATHKAR",2);
 GiveXPToCreature(oPC,150);
}
