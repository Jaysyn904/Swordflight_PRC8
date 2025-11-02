void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 SendMessageToPC(oPC,"A magical object supporting your foes has been destroyed.");
 GiveXPToCreature(oPC,50);
}
