int StartingConditional()
{
  int nTry=GetLocalInt(GetArea(OBJECT_SELF),"TRACKDONE") == 1;
  return nTry;
}
