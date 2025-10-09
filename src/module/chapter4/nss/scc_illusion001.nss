int StartingConditional()
{
 int nHenchDead=GetLocalInt(GetModule(),"HENCHCASTDEAD");

 if (nHenchDead==1)
  return TRUE;

 return FALSE;
}
