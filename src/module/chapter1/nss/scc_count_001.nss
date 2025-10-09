int StartingConditional()
{
  int nTalk = GetLocalInt(OBJECT_SELF,"PCTALK") == 1;
  return nTalk;
}
