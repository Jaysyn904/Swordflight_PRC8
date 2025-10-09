void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_pirateB");
 location lJump=GetLocation(GetObjectByTag("wp_pirate005"));
 int nTime=GetTimeHour();

 SetLocalFloat(GetModule(),"MAINQUEST",1.1);
 AddJournalQuestEntry("j_pirateB",3,oPC);
 GiveXPToCreature(oPC,nXP/4);

 //if (nTime > 21 && nTime < 3)
  //SetTime(nTime+2,0,0,0);

 //else
  //SetTime(23,0,0,0);

 AssignCommand(oPC,JumpToLocation(lJump));
 DelayCommand(3.5,FloatingTextStringOnCreature("In due course, you and the crew make your way to the pirate vessel, and assail it.",oPC));
}
