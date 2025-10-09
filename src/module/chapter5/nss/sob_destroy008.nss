void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 SendMessageToPC(oPC,"You destroyed a very strong door.");
 GiveXPToCreature(oPC,15);
}
