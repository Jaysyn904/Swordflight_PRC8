void main()
{
 object oPC=GetLastUnlocked();

 if (!GetIsPC(oPC) && GetAssociateType(oPC)==ASSOCIATE_TYPE_NONE)
  return;

 if (!GetIsPC(oPC))
  oPC=GetMaster(oPC);

 GiveXPToCreature(oPC,150);
 SendMessageToPC(oPC,"You have unlocked this trap door, gaining access to a goblinoid supply cache.");
}
