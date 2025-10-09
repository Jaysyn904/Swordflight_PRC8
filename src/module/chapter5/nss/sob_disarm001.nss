void main()
{
 object oPC=GetLastDisarmed();

 if (GetIsPC(oPC))
  {
   int nLevelXP=60/GetHitDice(oPC);
   int nDiffXP=GetTrapDisarmDC(OBJECT_SELF)/3;
   int nXP=nLevelXP+nDiffXP;

   GiveXPToCreature(oPC,nXP);
  }

 else if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   GiveXPToCreature(GetMaster(oPC),GetTrapDisarmDC(OBJECT_SELF)/10);
  }
}
