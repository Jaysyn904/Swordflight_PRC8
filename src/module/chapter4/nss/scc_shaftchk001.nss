int StartingConditional()
{
 object oBlock=GetNearestObjectByTag("pl_catboulder004");

 if (GetIsObjectValid(oBlock) && !GetIsDead(oBlock))
  return TRUE;

 return FALSE;
}
