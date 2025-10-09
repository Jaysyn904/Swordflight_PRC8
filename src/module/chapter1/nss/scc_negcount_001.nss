int StartingConditional()
{
  int nTalk = GetLocalInt(OBJECT_SELF,"ONCEDONE");

  if (nTalk == TRUE)
  return FALSE;

 return TRUE;
}
