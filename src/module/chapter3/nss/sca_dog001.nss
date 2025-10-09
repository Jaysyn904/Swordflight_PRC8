void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 location lJump=GetLocation(GetObjectByTag("wp_dukedog001"));
 object oBoy=GetObjectByTag("child004");
 int nXP=GetJournalQuestExperience("j_dog");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dog");

 if (nQuest==4)
  {
   AddJournalQuestEntry("j_dog",5,oPC);
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   AddJournalQuestEntry("j_dog",3,oPC);
   GiveXPToCreature(oPC,nXP/2);
  }

 SetLocalInt(oSelf,"PCTALK",1);
 SetLocalInt(oBoy,"PCTALK",2);
 AssignCommand(oPC,JumpToLocation(lJump));
 JumpToLocation(lJump);
}
