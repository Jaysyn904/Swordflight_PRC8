int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nNote=GetLocalInt(GetModule(),"TITANCOUNT");

 if (nNote==2)
  return TRUE;

 return FALSE;
}
