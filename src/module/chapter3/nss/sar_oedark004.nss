void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oDoom=GetObjectByTag("doomknight102");

 if (!GetIsPC(oPC))
  return;


 SetLocalInt(OBJECT_SELF,"PCHERE",TRUE);

 if (nDone==FALSE)
  {
   SetCutsceneMode(oPC);
   DelayCommand(2.0,AssignCommand(oPC,ActionMoveToObject(oDoom,TRUE)));
   DelayCommand(2.0,AssignCommand(oPC,ActionStartConversation(oDoom)));
   DelayCommand(6.0,SetCutsceneMode(oPC,FALSE));
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
