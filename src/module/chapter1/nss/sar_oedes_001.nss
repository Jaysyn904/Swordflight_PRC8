void main()
{
 object oEnter=GetEnteringObject();
 int nXP=GetXP(oEnter);
 int nLevel=GetHitDice(oEnter);
 int nReward=100/nLevel;

 if (GetIsPC(oEnter) && !GetIsPossessedFamiliar(oEnter) && GetLocalInt(GetModule(),"RUINEXIT")==FALSE)
  {
   FloatingTextStringOnCreature("You have found a way out of the ruins.",oEnter);
   AddJournalQuestEntry("j_ruins",8,oEnter);

   if (nXP < 6000)
    {
     GiveXPToCreature(oEnter,(6000-nXP)+nReward);
    }

   else
    {
     GiveXPToCreature(oEnter,nReward);
    }

   SetLocalInt(GetModule(),"RUINEXIT",TRUE);
  }
}
