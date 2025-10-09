void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 //int nClass=GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)+GetLevelByClass(CLASS_TYPE_DRUID,oPC)+GetLevelByClass(CLASS_TYPE_RANGER,oPC);

 if (nDone==TRUE)
  return;

 if (GetIsPC(oPC))
  {
   GiveXPToCreature(oPC,25);
   AssignCommand(oPC,SpeakString("You come across the wreckage of a caravan, attacked by some sort of raiders while traveling the roads."));
   AddJournalQuestEntry("j_wildquest",1,oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
