void main()
{
 object oDoorA=GetObjectByTag("dr_mflayer025");
 object oDoorB=GetObjectByTag("dr_mflayer026");
 object oDoorC=GetObjectByTag("dr_mflayer027");
 object oDoorD=GetObjectByTag("dr_mflayer028");
 object oDoorE=GetObjectByTag("dr_mflayer029");
 object oDoorF=GetObjectByTag("dr_mflayer030");
 object oDoorG=GetObjectByTag("dr_mflayer031");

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
