void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 object oDerro=GetObjectByTag("derro003");
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   SetCutsceneMode(oPC);
   DelayCommand(2.0,AssignCommand(oPC,ActionMoveToObject(oDerro,TRUE)));
   DelayCommand(2.0,AssignCommand(oPC,ActionStartConversation(oDerro)));
   DelayCommand(7.0,SetCutsceneMode(oPC,FALSE));
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
