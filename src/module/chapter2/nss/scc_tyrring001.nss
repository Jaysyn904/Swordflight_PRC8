int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItemA=GetItemPossessedBy(oPC,"tyrringpiece001");
 object oItemB=GetItemPossessedBy(oPC,"tyrringpiece002");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrring");

 if (nJournal >= 1)
  return FALSE;

 if (GetIsObjectValid(oItemA))
  return TRUE;

 if (GetIsObjectValid(oItemB))
  return TRUE;

 return FALSE;
}
