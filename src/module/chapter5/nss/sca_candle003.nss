void main()
{
 object oPC=GetFirstPC();
 object oDoorA=GetObjectByTag("dr_candlekeep001");
 object oDoorB=GetObjectByTag("dr_candlekeep002");
 object oGuardA=GetObjectByTag("portkeep001");
 object oGuardB=GetObjectByTag("watcher101");
 object oHenchA=GetObjectByTag("zarala001");
 object oHenchB=GetObjectByTag("garad001");
 object oHenchC=GetObjectByTag("gund001");
 object oHenchD=GetObjectByTag("chelys001");
 object oHenchE=GetObjectByTag("korzob001");
 object oHenchF=GetObjectByTag("broadfoot002");

 SetLocked(oDoorA,FALSE);
 DelayCommand(0.1,AssignCommand(oDoorA,ActionOpenDoor(oDoorA)));
 AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
 SetLocked(oDoorB,TRUE);
 SetLocalInt(oDoorA,"PCTALK",0);
 SetLocalInt(oGuardB,"PCTALK",2);
 SetLocalInt(oGuardA,"PCTALK",2);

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
}
