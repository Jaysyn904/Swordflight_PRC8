void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMPA");
 object oDest=GetObjectByTag(sDest);

 AssignCommand(oPC,JumpToObject(oDest));
}
