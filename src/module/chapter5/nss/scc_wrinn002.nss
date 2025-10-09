int StartingConditional()
{
 int nVandal=GetLocalInt(GetModule(),"WRVANDAL");
 int nGold=GetGold(GetPCSpeaker());

 if (nVandal >= 1 && nGold >= nVandal*50)
  return TRUE;

 return FALSE;
}
