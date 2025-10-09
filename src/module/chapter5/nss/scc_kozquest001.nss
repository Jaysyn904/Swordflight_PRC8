int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oIdol=GetItemPossessedBy(oPC,"kozahidol001");
 int nEvil=GetLocalInt(GetModule(),"KOZEVIL");

 if (GetIsObjectValid(oIdol) && nEvil==TRUE)
  return TRUE;

 return FALSE;
}
