int StartingConditional()
{
 int nTime=GetTimeHour();

 if (nTime > 5 && nTime < 20)
  return FALSE;

 return TRUE;
}
