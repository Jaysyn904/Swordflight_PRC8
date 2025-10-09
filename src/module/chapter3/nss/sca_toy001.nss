//Jump Henchmen too far away to participate in conversation closer

void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("zarala001");
 object oNote=GetObjectByTag("wp_gatea002");

 SetMapPinEnabled(oNote,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
    {
     AssignCommand(oHenchA,JumpToObject(oPC));
    }
}
