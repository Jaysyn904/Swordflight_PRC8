void main()
{
 object oPC=GetPCSpeaker();
 int nAlt=GetLocalInt(OBJECT_SELF,"ALTERNATE");
 object oJumpA=GetObjectByTag("wp_zaztrans007");
 object oJumpB=GetObjectByTag("wp_zaztrans008");
 object oJumpC=GetObjectByTag("wp_psykilamb001");
 int nMurder=GetLocalInt(GetModule(),"MURDER");

 if (nMurder > 5)
  AssignCommand(oPC,JumpToObject(oJumpC));

 if (nAlt==TRUE)
  AssignCommand(oPC,JumpToObject(oJumpB));

 else
  AssignCommand(oPC,JumpToObject(oJumpA));
}
