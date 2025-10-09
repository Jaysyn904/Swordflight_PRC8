int StartingConditional()
{
  int nTalk = GetLocalInt(OBJECT_SELF,"ONCEDONE2");

  if (nTalk == TRUE)
  return FALSE;

 return TRUE;
}
