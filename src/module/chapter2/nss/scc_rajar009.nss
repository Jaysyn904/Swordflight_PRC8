int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nDeath=GetLocalInt(GetModule(),"TGMURDERA");

 if (nDeath > 0)
  return TRUE;

 return FALSE;
}
