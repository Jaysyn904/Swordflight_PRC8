void main()
{
 object oPC=GetEnteringObject();
 int nEnc=GetLocalInt(OBJECT_SELF,"SETDONE");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins");

 if (GetIsPC(oPC) && nEnc==FALSE && nJournal >= 9)
  {
   SetEncounterActive(TRUE,GetObjectByTag("specsorenc301"));
   SetEncounterActive(TRUE,GetObjectByTag("wightenc301"));
   SetEncounterActive(TRUE,GetObjectByTag("wightenc302"));
   SetEncounterActive(TRUE,GetObjectByTag("skeletonenc301"));
   SetEncounterActive(TRUE,GetObjectByTag("skeletonenc302"));
   SetLocalInt(OBJECT_SELF,"SETDONE",TRUE);
  }
}
