int StartingConditional()
{
    int iRat=GetLocalInt(GetModule(),"RATPLOT");

    if (iRat == 2)
        return TRUE;

    return FALSE;
}
