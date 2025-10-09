void main()
{
 object oPC=GetClickingObject();
 int nJournalA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins");
 int nJournalB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zarala");
 int nMonk=GetLocalInt(GetArea(OBJECT_SELF),"MONKSEEN");

 if (nJournalA >= 9 && nJournalB < 5 && nMonk==TRUE)
  {
   FloatingTextStringOnCreature("You should speak to the strange monk before leaving this area.",oPC);
  }

 else if (GetIsInCombat(oPC))
  {
   FloatingTextStringOnCreature("You must resolve any combat before leaving this area.",oPC);
  }

 else
  {
   AssignCommand(oPC,JumpToLocation(GetLocation(GetObjectByTag("camppoint002"))));
  }
}
