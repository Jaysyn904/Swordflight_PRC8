int StartingConditional()
{
  int nTalk = GetLocalInt(GetArea(OBJECT_SELF),"ASABITALK") == 1;
  return nTalk;
}
