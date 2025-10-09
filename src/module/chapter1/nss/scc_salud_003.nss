int StartingConditional()
{
    int iRat=GetLocalInt(GetModule(),"RATCOUNT"); //Max: 13
    int iPlot=GetLocalInt(GetModule(),"RATPLOT");

    if (iRat > 0 && iPlot < 4)
       return TRUE;

  return FALSE;
}
