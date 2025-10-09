void main()
{
 object oEnter=GetEnteringObject();
 int nLevel=GetHitDice(oEnter);
 int nReward=120/nLevel;
 int nJournal=GetLocalInt(oEnter,"NW_JOURNAL_ENTRYj_ruins");

 if (GetIsPC(oEnter) && !GetIsPossessedFamiliar(oEnter)
     && GetLocalInt(OBJECT_SELF,"PCDONE")==FALSE && nJournal==8)
  {
   FloatingTextStringOnCreature("You have finally found your way back to Kadath's camp.",oEnter);
   GiveXPToCreature(oEnter,nReward);
   SetLocalInt(OBJECT_SELF,"PCDONE",TRUE);
  }
}
