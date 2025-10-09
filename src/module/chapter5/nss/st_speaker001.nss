//Has a trigger cause an NPC whose tag matches the local string "MYSPEAKER" set on it go up to entering PC and start a converstion.
void main()
{
 object oSpeaker=GetObjectByTag(GetLocalString(OBJECT_SELF,"MYSPEAKER"));
 object oPC=GetEnteringObject();

 if (!GetIsPC(oPC))
  return;

 if (!GetIsObjectValid(oSpeaker))
  return;

 if (GetLocalInt(oSpeaker,"PCTALK") >= 1)
  return;

 if (!IsInConversation(oSpeaker) && !GetIsInCombat(oSpeaker) && !GetIsEnemy(oPC,oSpeaker))
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oSpeaker,ClearAllActions());
   AssignCommand(oSpeaker,ActionMoveToObject(oPC,TRUE));
   AssignCommand(oSpeaker,ActionStartConversation(oPC));
  }
}
