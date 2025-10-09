void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_gadaran");
 object oDoor=GetNearestObjectByTag("dr_gadaran001");
 object oPost=GetNearestObjectByTag("POST_gademployee001");

 GiveXPToCreature(oPC,nXP);
 ActionMoveToObject(oDoor);
 ActionInteractObject(oDoor);
 ActionSpeakString("The door is unlocked now.");
 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 ActionMoveToObject(oPost);
}
