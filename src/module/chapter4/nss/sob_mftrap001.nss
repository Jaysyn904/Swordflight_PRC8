void main()
{
 object oDoorA=GetObjectByTag("dr_mflayer018");
 object oDoorB=GetObjectByTag("dr_mflayer019");
 object oDoorC=GetObjectByTag("dr_mflayer020");
 object oDoorD=GetObjectByTag("dr_mflayer021");
 object oDoorE=GetObjectByTag("dr_mflayer022");
 object oDoorF=GetObjectByTag("dr_mflayer023");
 object oDoorG=GetObjectByTag("dr_mflayer024");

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
