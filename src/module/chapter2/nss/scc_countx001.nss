int StartingConditional()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALKX");

 if (nTalk > 1)
  return TRUE;

 return FALSE;
}
