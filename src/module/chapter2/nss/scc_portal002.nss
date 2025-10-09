int StartingConditional()
{
 object oYnal=GetObjectByTag("ynal102");

 if (GetIsObjectValid(oYnal) && !GetIsDead(oYnal))
  return FALSE;

 return TRUE;
}
