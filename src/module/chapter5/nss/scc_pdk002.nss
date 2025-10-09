int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oRing=GetItemPossessedBy(oPC,"pdkring001");

 if (GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC) < 1)
  return FALSE;

 if (GetIsObjectValid(oRing))
  return TRUE;

 return FALSE;
}
