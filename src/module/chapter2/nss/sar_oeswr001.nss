void main()
{
 object oPC=GetEnteringObject();
 int nSewer=GetLocalInt(GetModule(),"SEWERAREA1");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zefsword");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oSemu=GetObjectByTag("semu001");


 if (GetIsPC(oPC) && nSewer==FALSE)
  {
   SetLocalInt(GetModule(),"SEWERAREA1",TRUE);
  }

 if (GetIsPC(oPC) && nQuest > 1 && nDone==FALSE)
  {
   DelayCommand(2.0,FloatingTextStringOnCreature("As you come up into the sewers, you notice Semu Naraka nearby, on the other side of the fence.",oPC));
   DelayCommand(3.0,AssignCommand(oSemu,SpeakString("Over here! Come Speak with me!")));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
