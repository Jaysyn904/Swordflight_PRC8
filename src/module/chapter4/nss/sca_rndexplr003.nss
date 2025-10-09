void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 string sReturn="wp_rndstart"+sID;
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

 SetLocalString(oMod,"RNDRETURN",sReturn);
}
