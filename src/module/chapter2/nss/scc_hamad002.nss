int StartingConditional()
{
 int nTold=GetLocalInt(GetModule(),"HAMADTOLD1");

 if (nTold==1)
  return TRUE;

 return FALSE;
}
