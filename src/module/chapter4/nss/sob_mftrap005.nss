void main()
{
 object oDoorA=GetObjectByTag("dr_mflayer068");
 object oDoorB=GetObjectByTag("dr_mflayer069");
 object oDoorC=GetObjectByTag("dr_mflayer070");
 object oDoorD=GetObjectByTag("dr_mflayer071");
 object oDoorE=GetObjectByTag("dr_mflayer072");
 object oDoorF=GetObjectByTag("dr_mflayer073");
 object oDoorG=GetObjectByTag("dr_mflayer074");

 /*AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
 AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
 AssignCommand(oDoorC,ActionOpenDoor(oDoorC));
 AssignCommand(oDoorD,ActionOpenDoor(oDoorD));
 AssignCommand(oDoorE,ActionOpenDoor(oDoorE));
 AssignCommand(oDoorF,ActionOpenDoor(oDoorF));
 AssignCommand(oDoorG,ActionOpenDoor(oDoorG));*/

 DestroyObject(oDoorA);
 DestroyObject(oDoorB);
 DestroyObject(oDoorC);
 DestroyObject(oDoorD);
 DestroyObject(oDoorE);
 DestroyObject(oDoorF);
 DestroyObject(oDoorG);
}
