void main()
{
 object oPC=GetEnteringObject();
 int nDirA=GetLocalInt(GetModule(),"SELTDIR");
 int nDirB=GetLocalInt(OBJECT_SELF,"NORTH");
 object oDoorA=GetObjectByTag("dr_selt005");
 object oDoorB=GetObjectByTag("dr_selt006");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_seltemple");
 int nXP=GetJournalQuestExperience("j_seltemple");

 if (!GetIsPC(oPC))
  return;

 if (nQuest != 2)
  return;

 if (nDirA==1 && nDirB==1)
  {
   SetLocked(oDoorA,FALSE);
   AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
   AssignCommand(oPC,SpeakString("You see the man you are pursuing dart into the door at the end of this alleyway!"));
   AddJournalQuestEntry("j_seltemple",4,oPC);
   GiveXPToCreature(oPC,nXP/10);
  }

 else if (nDirA==2 && nDirB==2)
  {
   SetLocked(oDoorB,FALSE);
   AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
   AssignCommand(oPC,SpeakString("You see the man you are pursuing dart into the door at the end of this alleyway!"));
   AddJournalQuestEntry("j_seltemple",4,oPC);
   GiveXPToCreature(oPC,nXP/10);
  }

 else if (nDirB==0)
  {
   AssignCommand(oPC,SpeakString("Numerous paths start branching out from this point. If the man you are seeking came this way, it is doubtful you will ever find him, and too much time has passed to profitably follow another trail. It would appear he has escaped."));
   AddJournalQuestEntry("j_seltemple",3,oPC);
  }

 else
  {
   AssignCommand(oPC,SpeakString("The alleyway dead-ends here, with no evidence that the man you are pursuing came this way, and too much time has passed to profitably follow another trail. It would appear he has escaped."));
   AddJournalQuestEntry("j_seltemple",3,oPC);
  }
}
