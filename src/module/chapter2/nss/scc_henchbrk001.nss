int StartingConditional()
{
 int nBreak=GetLocalInt(OBJECT_SELF,"HENCHBREAK");

 if (nBreak==1)
  return TRUE;

 return FALSE;
}
