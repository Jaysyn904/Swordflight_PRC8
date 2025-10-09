void main()
{
 object oPC=GetEnteringObject();
 int nJournalA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins");
 int nJournalB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zarala");
 int nMonk=GetLocalInt(GetArea(OBJECT_SELF),"MONKSEEN");
 object oMonk=GetObjectByTag("firemonk001");

 if (GetIsPC(oPC) && nJournalA >= 9 && nJournalB < 5 && nMonk==FALSE)
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oMonk,ClearAllActions());
   AssignCommand(oMonk,ActionMoveToObject(oPC));
   AssignCommand(oMonk,ActionStartConversation(oPC));
   SetLocalInt(GetArea(OBJECT_SELF),"MONKSEEN",TRUE);
  }
}
