int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);
 int nGold=GetGold(oPC);
 object oGem=GetItemPossessedBy(oPC,"NW_IT_GEM005");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_lute");

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (nQuest > 1)
  return FALSE;

 if (!GetIsObjectValid(oGem))
  return FALSE;

 if (nGold < 750)
  return FALSE;

 return TRUE;
}
