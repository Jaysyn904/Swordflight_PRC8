int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nDeath=GetLocalInt(GetModule(),"TGMURDERB");

 if (nDeath > 0)
  return TRUE;

 return FALSE;
}
