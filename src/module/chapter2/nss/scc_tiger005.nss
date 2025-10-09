int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_animalship");
 object oItemA=GetItemPossessedBy(oPC,"tigerdagger101");
 object oItemB=GetItemPossessedBy(oPC,"dogrod001");

 if (GetIsObjectValid(oItemA))
  return TRUE;

 if (GetIsObjectValid(oItemB))
  return TRUE;

 return FALSE;
}
