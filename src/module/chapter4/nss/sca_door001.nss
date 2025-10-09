void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=OBJECT_SELF;
 object oHenchA=GetObjectByTag("zarala001");
 object oHenchB=GetObjectByTag("schnella001");

 SetLocked(oDoor,FALSE);
 AssignCommand(oDoor,ActionOpenDoor(oDoor));
 SendMessageToPC(oPC,"The door is now open.");
 GiveXPToCreature(oPC,100);

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
    {
     AssignCommand(oHenchA,JumpToObject(oPC));
    }

 if (GetAssociateType(oHenchB) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchB) > 10.0)
    {
     AssignCommand(oHenchB,JumpToObject(oPC));
    }
}
