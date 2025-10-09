void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP2");
 location lDest=GetLocation(GetObjectByTag(sDest));

 AssignCommand(oPC,JumpToLocation(lDest));
}
