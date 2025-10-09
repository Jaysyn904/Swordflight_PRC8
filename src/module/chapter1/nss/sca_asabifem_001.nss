void main()
{
 //Jump Zarala closer if necessary
 object oPC=GetPCSpeaker();
 object oHench=GetObjectByTag("zarala001");
 float fDistance=GetDistanceBetween(OBJECT_SELF, oHench);

 if (GetAssociateType(oHench) == ASSOCIATE_TYPE_HENCHMAN && fDistance > 10.0)
    {
     AssignCommand(oHench,JumpToObject(oPC));
    }

 //Set Integer for all Asabi mothers
 SetLocalInt(GetArea(OBJECT_SELF),"ASABITALK",1);
}
