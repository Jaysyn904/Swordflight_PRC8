
int StartingConditional()
{
     int idr = d6(1);
    if (idr > 1)
        return FALSE;

    int iPCclass=GetClassByPosition(1,GetPCSpeaker());
    int iOSclass=GetClassByPosition(1,OBJECT_SELF);
    if (iPCclass==iOSclass)
        return TRUE;

    return FALSE;
}
