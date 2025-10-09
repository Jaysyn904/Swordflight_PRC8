int StartingConditional()
{
    int nVandal=GetLocalInt(GetModule(),"SSVANDAL");
    int nGold=GetGold(GetPCSpeaker());

    if (nVandal >= 1 && nGold >= nVandal*15)
     return TRUE;

    return FALSE;
}
