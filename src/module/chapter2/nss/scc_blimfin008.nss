int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_machine");
 object oPartA=GetItemPossessedBy(oPC,"machinepart001");
 object oPartB=GetItemPossessedBy(oPC,"machinepart002");
 object oPartC=GetItemPossessedBy(oPC,"machinepart003");

 if (nJournal < 5)
  return FALSE;

 if (GetIsObjectValid(oPartA))
  return TRUE;

 if (GetIsObjectValid(oPartB))
  return TRUE;

 if (GetIsObjectValid(oPartC))
  return TRUE;

 return FALSE;
}
