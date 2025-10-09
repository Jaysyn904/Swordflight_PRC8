int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nLeft=GetLocalInt(OBJECT_SELF,"LEFT");

 if (nLeft > 0)
  return TRUE;

 return FALSE;
}
