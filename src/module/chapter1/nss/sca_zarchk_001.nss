//Debugging Script
//If Zarala is too far away to participate in conversation when called for,
//jump her closer.

void main()
{
 object oPC=GetPCSpeaker();
 object oHench=GetObjectByTag("zarala001");
 float fDistance=GetDistanceBetween(OBJECT_SELF, oHench);

 if (GetAssociateType(oHench) == ASSOCIATE_TYPE_HENCHMAN && fDistance > 10.0)
    {
     AssignCommand(oHench,JumpToObject(oPC));
    }

}
