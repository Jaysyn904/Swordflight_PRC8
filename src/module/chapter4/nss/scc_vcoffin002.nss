int StartingConditional()
{
 object oSpearA=GetItemPossessedBy(GetPCSpeaker(),"vampkiller001");
 object oSpearB=GetItemPossessedBy(GetPCSpeaker(),"vampkiller004");

 if (GetIsObjectValid(oSpearA))
  return TRUE;

 if (GetIsObjectValid(oSpearB))
  return TRUE;

 return FALSE;
}
