void main()
{
 object oPC=GetPCSpeaker();
 string sTag=GetLocalString(OBJECT_SELF,"MYJUMP");
 object oJump=GetObjectByTag(sTag);
 location lJump=GetLocation(oJump);

 AssignCommand(oPC,JumpToLocation(lJump));
}
