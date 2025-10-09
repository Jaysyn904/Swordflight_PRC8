void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 SendMessageToPC(oPC,"An obstruction has been removed.");
 GiveXPToCreature(oPC,15);
}
