void main()
{
 object oSign=GetObjectByTag("pl_wrsign001");
 object oNote=GetObjectByTag("wp_stenrift001");
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("zarala001");

 SetMapPinEnabled(oNote,1);
 //SetLocalInt(oSign,"PCTALK",1);

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
  {
   AssignCommand(oHenchA,JumpToObject(oPC));
  }
}
