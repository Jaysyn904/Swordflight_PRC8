void main()
{
 object oPC=GetClickingObject();
 object oJumpA=GetObjectByTag("wp_drselt007");
 object oJumpB=GetObjectByTag("wp_drselt008");
 int nDir=GetLocalInt(GetModule(),"SELTDIR");

 if (nDir==1)
  AssignCommand(oPC,JumpToObject(oJumpA));

 else
  AssignCommand(oPC,JumpToObject(oJumpB));
}
