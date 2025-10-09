int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_magicmaterial");
 object oReagentA=GetItemPossessedBy(oPC,"NW_IT_MSMLMISC08"); //Fire Beetle Belly
 object oReagentB=GetItemPossessedBy(oPC,"NW_IT_MSMLMISC19"); //Fairy Dust
 object oReagentC=GetItemPossessedBy(oPC,"NW_IT_MSMLMISC07"); //Ettercap Gland
 object oReagentD=GetItemPossessedBy(oPC,"nw_it_msmlmisc25"); //Ichor
 object oReagentE=GetItemPossessedBy(oPC,"NW_IT_MSMLMISC12"); //Fenberry
 object oReagentF=GetItemPossessedBy(oPC,"basiliskeye001"); //Basilisk's Eye
 object oReagentG=GetItemPossessedBy(oPC,"NW_IT_MSMLMISC14"); //Gargoyle Skull

 if (nJournal < 1)
  return FALSE;

 if (GetIsObjectValid(oReagentA))
  return TRUE;

 if (GetIsObjectValid(oReagentB))
  return TRUE;

 if (GetIsObjectValid(oReagentC))
  return TRUE;

 if (GetIsObjectValid(oReagentD))
  return TRUE;

 if (GetIsObjectValid(oReagentE))
  return TRUE;

 if (GetIsObjectValid(oReagentF))
  return TRUE;

 if (GetIsObjectValid(oReagentG))
  return TRUE;

 return FALSE;
}
