void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oWolf=GetObjectByTag("werewolf101");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   SetCutsceneMode(oPC);
   DelayCommand(2.0,AssignCommand(oPC,ActionMoveToObject(oWolf,TRUE)));
   DelayCommand(2.0,AssignCommand(oPC,ActionStartConversation(oWolf)));
   DelayCommand(6.0,SetCutsceneMode(oPC,FALSE));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
