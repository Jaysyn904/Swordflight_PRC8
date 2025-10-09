//Check if PC belongs to an unusual class for his race
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nOdd=GetLocalInt(oPC,"ODDCLASS");

 if (nOdd==TRUE)
  return TRUE;

 return FALSE;
}
