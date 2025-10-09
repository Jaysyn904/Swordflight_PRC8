int StartingConditional()
{
    int iRat=GetLocalInt(GetModule(),"RATPLOT");

    if (iRat > 3)
        return TRUE;

    return FALSE;
}
