//Jump Henchmen too far away to participate in conversation closer

void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("zarala001");
 object oHenchB=GetObjectByTag("schnella001");

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
    {
     AssignCommand(oHenchA,JumpToObject(oPC));
    }

 if (GetAssociateType(oHenchB) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchB) > 10.0)
    {
     AssignCommand(oHenchB,JumpToObject(oPC));
    }

  /*if (GetAssociateType(oHenchC) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchC) > 10.0)
    {
     AssignCommand(oHenchC,JumpToObject(oPC));
    }

  if (GetAssociateType(oHenchD) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchD) > 10.0)
    {
     AssignCommand(oHenchD,JumpToObject(oPC));
    }

  if (GetAssociateType(oHenchE) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchE) > 10.0)
    {
     AssignCommand(oHenchE,JumpToObject(oPC));
    }*/
}
