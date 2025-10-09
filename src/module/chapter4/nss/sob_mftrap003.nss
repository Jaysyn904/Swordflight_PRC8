void main()
{
 object oDoorA=GetObjectByTag("dr_mflayer043");
 object oDoorB=GetObjectByTag("dr_mflayer044");
 object oDoorC=GetObjectByTag("dr_mflayer045");
 object oDoorD=GetObjectByTag("dr_mflayer046");
 object oDoorE=GetObjectByTag("dr_mflayer047");
 object oDoorF=GetObjectByTag("dr_mflayer048");
 object oDoorG=GetObjectByTag("dr_mflayer049");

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
