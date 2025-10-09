int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oBoneA=GetItemPossessedBy(oPC,"dwarfbone101");
 object oBoneB=GetItemPossessedBy(oPC,"dwarfbone102");
 object oBoneC=GetItemPossessedBy(oPC,"dwarfbone103");
 object oBoneD=GetItemPossessedBy(oPC,"dwarfbone104");
 object oBoneE=GetItemPossessedBy(oPC,"dwarfbone105");
 object oBoneF=GetItemPossessedBy(oPC,"dwarfbone106");
 object oBoneG=GetItemPossessedBy(oPC,"dwarfbone107");
 object oBoneH=GetItemPossessedBy(oPC,"dwarfbone108");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dghost");

 if (nQuest < 1)
  return FALSE;

 if (GetIsObjectValid(oBoneA))
  return TRUE;

 if (GetIsObjectValid(oBoneB))
  return TRUE;

 if (GetIsObjectValid(oBoneC))
  return TRUE;

 if (GetIsObjectValid(oBoneD))
  return TRUE;

 if (GetIsObjectValid(oBoneE))
  return TRUE;

 if (GetIsObjectValid(oBoneF))
  return TRUE;

 if (GetIsObjectValid(oBoneG))
  return TRUE;

 if (GetIsObjectValid(oBoneH))
  return TRUE;

 return FALSE;
}
