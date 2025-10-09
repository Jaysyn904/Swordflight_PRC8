void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 location lDestA=GetLocation(GetObjectByTag("wp_tgescape001"));
 location lDestB=GetLocation(GetObjectByTag("wp_tgescape002"));

 SetLocalInt(oSelf,"PCTALK",0);
 AddJournalQuestEntry("j_thiefC",4,oPC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"serkcarpet002",lDestA);
 DelayCommand(0.3,AssignCommand(oPC,JumpToLocation(lDestB)));
}
