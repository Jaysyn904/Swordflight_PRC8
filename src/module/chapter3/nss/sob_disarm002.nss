void main()
{
 object oPC=GetLastDisarmed();
 int nGuild=GetLocalInt(GetFirstPC(),"NW_JOURNAL_ENTRYj_tguild");

 if (GetIsPC(oPC))
  {
   int nLevelXP=60/GetHitDice(oPC);
   int nDiffXP=GetTrapDisarmDC(OBJECT_SELF)/3;
   int nXP=nLevelXP+nDiffXP;

   GiveXPToCreature(oPC,nXP);
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   FloatingTextStringOnCreature("You have removed a trap protecting an innocent person's goods.",oPC);
  }

 else if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   object oMaster=GetMaster(oPC);

   GiveXPToCreature(oMaster,GetLockUnlockDC(OBJECT_SELF)/10);

   if (GetAlignmentLawChaos(oMaster)==ALIGNMENT_LAWFUL && nGuild < 4)
     {
      AdjustAlignment(oMaster,ALIGNMENT_CHAOTIC,1);
      FloatingTextStringOnCreature("You remove a trap barring access somewhere you have no legitimate business.",oMaster);
     }
  }
}
