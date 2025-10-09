//Jump Henchmen too far away to participate in conversation closer

void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("zarala001");
 object oHenchB=GetObjectByTag("barghun001");
 object oHenchC=GetObjectByTag("hrangarak001");
 object oHenchD=GetObjectByTag("gunkruzelle001");
 object oHenchE=GetObjectByTag("ishadin001");
 object oHenchF=GetObjectByTag("chelys001");
 object oHenchG=GetObjectByTag("snajagh001");
 object oHenchH=GetObjectByTag("talu001");
 object oHenchI=GetObjectByTag("zagash001");
 object oHenchJ=GetObjectByTag("jalar001");

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
    {
     AssignCommand(oHenchA,JumpToObject(oPC));
    }

 if (GetAssociateType(oHenchB) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchB) > 10.0)
    {
     AssignCommand(oHenchB,JumpToObject(oPC));
    }

  if (GetAssociateType(oHenchC) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchC) > 10.0)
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
     }

  if (GetAssociateType(oHenchF) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchF) > 10.0)
    {
     AssignCommand(oHenchF,JumpToObject(oPC));
    }

   if (GetAssociateType(oHenchG) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchG) > 10.0)
    {
     AssignCommand(oHenchG,JumpToObject(oPC));
    }

   if (GetAssociateType(oHenchH) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchH) > 10.0)
    {
     AssignCommand(oHenchH,JumpToObject(oPC));
    }

   if (GetAssociateType(oHenchI) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchI) > 10.0)
    {
     AssignCommand(oHenchI,JumpToObject(oPC));
    }

   if (GetAssociateType(oHenchJ) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchJ) > 10.0)
    {
     AssignCommand(oHenchJ,JumpToObject(oPC));
    }
}
