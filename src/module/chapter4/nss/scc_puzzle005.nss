int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRight=GetLocalInt(OBJECT_SELF,"RIGHT");

 if (nRight > 0)
  return TRUE;

 return FALSE;
}
