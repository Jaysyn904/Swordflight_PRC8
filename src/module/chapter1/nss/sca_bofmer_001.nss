void main()
{
 object oPC=GetPCSpeaker();

 AddJournalQuestEntry("j_sewer1",1,oPC);
 AddJournalQuestEntry("j_sewer2",1,oPC);
 CreateItemOnObject("nw_it_mpotion001",oPC, 2); //Cure Light Wounds Potion
 CreateItemOnObject("nw_it_spdvscr302",oPC, 1); //Remove Disease Scroll
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
