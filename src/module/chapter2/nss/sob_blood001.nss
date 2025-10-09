void main()
{
 object oPC=GetLastKiller();
 location lSelf=GetLocation(OBJECT_SELF);

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 CreateObject(OBJECT_TYPE_PLACEABLE,"plc_bloodstain",lSelf);
 GiveXPToCreature(oPC,10);
}
