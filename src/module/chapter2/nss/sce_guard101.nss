void main()
{
 object oDoor=GetNearestObjectByTag("dr_specjail001");
 object oPost=GetNearestObjectByTag("POST_specgrd001");

 if (GetLocalInt(OBJECT_SELF,"PCTALK") == 1)
  {
   ActionMoveToObject(oDoor);
   ActionInteractObject(oDoor);
   ActionSpeakString("The door is unlocked now.");
   SetLocked(oDoor,FALSE);
   ActionMoveToObject(oPost);
  }
}
