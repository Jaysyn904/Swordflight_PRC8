int StartingConditional()
{
 int nMeal=GetLocalInt(GetModule(),"MEAL");
 int nRnd=d2();
 int nTime=GetTimeHour();

 if (nMeal==TRUE)
  return FALSE;

 if (nRnd > 1)
  return FALSE;

 if (nTime > 17 && nTime < 20)
  return TRUE;

 return FALSE;
}
