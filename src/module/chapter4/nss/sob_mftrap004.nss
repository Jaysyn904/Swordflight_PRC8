void main()
{
 object oDoorA=GetObjectByTag("dr_mflayer061");
 object oDoorB=GetObjectByTag("dr_mflayer062");
 object oDoorC=GetObjectByTag("dr_mflayer063");
 object oDoorD=GetObjectByTag("dr_mflayer064");
 object oDoorE=GetObjectByTag("dr_mflayer065");
 object oDoorF=GetObjectByTag("dr_mflayer066");
 object oDoorG=GetObjectByTag("dr_mflayer067");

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
