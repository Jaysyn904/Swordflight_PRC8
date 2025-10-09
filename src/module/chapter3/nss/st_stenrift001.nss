void main()
{
 object oPC=GetEnteringObject();
 object oSten=GetObjectByTag("stenrift102");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SetCutsceneMode(oPC);
 AssignCommand(oPC,ActionMoveToObject(oSten,TRUE));
 AssignCommand(oPC,ActionStartConversation(oSten));
 DelayCommand(5.0,SetCutsceneMode(oPC,FALSE));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
