void main()
{
 object oPC=GetPCSpeaker();
 int nAlt=GetLocalInt(OBJECT_SELF,"ALTERNATE");
 object oJumpA=GetObjectByTag("wp_zaztrans003");
 object oJumpB=GetObjectByTag("wp_zaztrans004");
 object oJumpC=GetObjectByTag("wp_psykilamb001");
 int nMurder=GetLocalInt(GetModule(),"MURDER");

 if (nMurder > 5)
  AssignCommand(oPC,JumpToObject(oJumpC));

 else if (nAlt==TRUE)
  AssignCommand(oPC,JumpToObject(oJumpB));

 else
  AssignCommand(oPC,JumpToObject(oJumpA));
}
