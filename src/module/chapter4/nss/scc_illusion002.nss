int StartingConditional()
{
 int nHenchDead=GetLocalInt(GetModule(),"HENCHCASTDEAD");

 if (nHenchDead==2)
  return TRUE;

 return FALSE;
}
