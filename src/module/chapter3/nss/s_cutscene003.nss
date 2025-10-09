void main()
{
 object oPC=GetFirstPC();
 location lJump=GetLocation(GetObjectByTag("wp_valkpt004"));
 object oArea=GetArea(GetObjectByTag("wp_zekcut001"));
 int nDone=GetLocalInt(oArea,"CUTDONE");

 if (nDone==2)
  return;

 AssignCommand(oPC,JumpToLocation(lJump));
 SetLocalInt(oArea,"CUTDONE",2);
}
