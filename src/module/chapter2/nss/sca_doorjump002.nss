void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMPB");
 object oDest=GetObjectByTag(sDest);

 AssignCommand(oPC,JumpToObject(oDest));
}
