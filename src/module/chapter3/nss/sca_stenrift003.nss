void main()
{
 object oPC=GetFirstPC();
 object oDoor=GetNearestObjectByTag("dr_stenrift005");

 ActionMoveToObject(oDoor);
 ActionInteractObject(oDoor);
 ActionWait(1.0);
 ActionSpeakString("The door is unlocked now.");
 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AddJournalQuestEntry("j_perform",2,oPC);
}
