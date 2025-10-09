//Odd class plus random factor
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nOdd=GetLocalInt(oPC,"ODDCLASS");
 int nDr=d6();

 if (nDr > 1)
  return FALSE;

 if (nOdd==TRUE)
  return TRUE;

 return FALSE;
}
