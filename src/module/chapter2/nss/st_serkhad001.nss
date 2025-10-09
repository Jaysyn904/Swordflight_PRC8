void main()
{
 object oPC=GetEnteringObject();
 int nCheck=GetLocalInt(GetArea(OBJECT_SELF),"VAULTENTER");

 if (GetIsPC(oPC) && nCheck==1)
  {
   FloatingTextStringOnCreature("You to return to find the door locked and guarded!",oPC);
   DelayCommand(1.5,FloatingTextStringOnCreature("Perhaps the guards detected some evidence of your presence in the estate.",oPC));
   DelayCommand(3.0,FloatingTextStringOnCreature("You will have to find another way out.",oPC));
   SetLocalInt(GetArea(OBJECT_SELF),"VAULTENTER",2);
   AddJournalQuestEntry("j_thiefC",3,oPC);
  }
}
