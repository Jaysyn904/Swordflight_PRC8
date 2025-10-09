int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oGearA=GetItemPossessedBy(oPC,"monkitemx001");
 object oGearB=GetItemPossessedBy(oPC,"monkitemx002");
 object oGearC=GetItemPossessedBy(oPC,"monkitemx003");
 object oGearD=GetItemPossessedBy(oPC,"monkitemx004");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_monk");

 if (nJournal != 3)
  return FALSE;

 if (GetIsObjectValid(oGearA))
  return TRUE;

 if (GetIsObjectValid(oGearB))
  return TRUE;

 if (GetIsObjectValid(oGearC))
  return TRUE;

 if (GetIsObjectValid(oGearD))
  return TRUE;

 return FALSE;
}
