int StartingConditional()
{
 int nTime=GetTimeHour();

 if (nTime > 5 && nTime < 19)
  return FALSE;

 return TRUE;
}
