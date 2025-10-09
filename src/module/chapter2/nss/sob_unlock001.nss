//Gives PC experience for picking a lock.
void main()
{
 object oPC=GetLastUnlocked();

 if (GetIsPC(oPC))
  {
   int nLevelXP=60/GetHitDice(oPC);
   int nDiffXP=GetLockUnlockDC(OBJECT_SELF)/3;
   int nXP=nLevelXP+nDiffXP;

   GiveXPToCreature(oPC,nXP);
  }

 else if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   GiveXPToCreature(GetMaster(oPC),GetLockUnlockDC(OBJECT_SELF)/10);
  }
}
