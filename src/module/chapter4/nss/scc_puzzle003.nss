int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oEye=GetItemPossessedBy(oPC,"eyeblue001");
 int nLeft=GetLocalInt(OBJECT_SELF,"LEFT");

 if (nLeft > 0)
  return FALSE;

 if (GetIsObjectValid(oEye))
  return TRUE;

 return FALSE;
}
