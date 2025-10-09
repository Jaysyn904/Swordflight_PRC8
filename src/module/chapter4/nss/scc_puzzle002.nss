int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oEye=GetItemPossessedBy(oPC,"eyered001");
 int nRight=GetLocalInt(OBJECT_SELF,"RIGHT");

 if (nRight > 0)
  return FALSE;

 if (GetIsObjectValid(oEye))
  return TRUE;

 return FALSE;
}
