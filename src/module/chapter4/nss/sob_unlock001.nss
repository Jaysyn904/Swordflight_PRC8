//Gives PC experience for picking a lock.
void main()
{
 object oPC=GetLastUnlocked();

 if (GetIsPC(oPC))
  {
   int nLevelXP=60/GetHitDice(oPC);
   int nDiff=GetLockUnlockDC(OBJECT_SELF);
   int nDiffXP=nDiff/3;
   int nXP=nLevelXP+nDiffXP;

   GiveXPToCreature(oPC,nXP);

   if (nDiff > 49 && nDiff < 60)
    {
     SendMessageToPC(oPC,"Only a highly skilled thief could pick a lock of this complexity.");
     SendMessageToPC(oPC,"Bonus Mastery XP:");
     GiveXPToCreature(oPC,nDiff/5);
    }

   else if (nDiff > 59)
    {
     SendMessageToPC(oPC,"Only a Master Thief could pick a lock of this complexity.");
     SendMessageToPC(oPC,"Bonus Mastery XP:");
     GiveXPToCreature(oPC,nDiff/4);
    }
  }

 else if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   GiveXPToCreature(GetMaster(oPC),GetLockUnlockDC(OBJECT_SELF)/10);
  }
}
