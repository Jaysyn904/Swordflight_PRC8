int StartingConditional()
{
  int nTalk = GetLocalInt(GetArea(OBJECT_SELF),"DOORTALK") == 1;
  return nTalk;
}
