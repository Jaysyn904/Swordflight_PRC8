void main()
{
 object oPC=GetPCSpeaker();
 int nBig=GetLocalInt(GetModule(),"BIGQUEST");
 object oMoveA=GetObjectByTag("wp_zmaze005");
 object oMoveB=GetObjectByTag("wp_zmaze006");

 if (nBig==TRUE)
  AssignCommand(oPC,JumpToObject(oMoveA));

 else
  AssignCommand(oPC,JumpToObject(oMoveB));
}
