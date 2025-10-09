int StartingConditional()
{
 int nDog=GetLocalInt(GetModule(),"BLINKCOUNT");

 if (nDog >= 7)
  return FALSE;

 if (nDog >= 1)
  return TRUE;

 return FALSE;
}
