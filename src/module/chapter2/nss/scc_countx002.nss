int StartingConditional()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALKX");

 if (nTalk > 3)
  return TRUE;

 return FALSE;
}
