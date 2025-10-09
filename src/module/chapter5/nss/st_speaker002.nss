//Has a trigger cause an NPC whose tag matches the local string "MYSPEAKER" set on it go up to entering PC and start a converstion.
void main()
{
 object oSpeaker=GetObjectByTag("quord001");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oPC=GetEnteringObject();

 if (!GetIsPC(oPC))
  return;

 if (!GetIsObjectValid(oSpeaker))
  return;

 if (fQuest != 3.4)
  return;

 if (!IsInConversation(oSpeaker) && !GetIsInCombat(oSpeaker) && !GetIsEnemy(oPC,oSpeaker))
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oSpeaker,ClearAllActions());
   AssignCommand(oSpeaker,ActionMoveToObject(oPC,TRUE));
   AssignCommand(oSpeaker,ActionStartConversation(oPC));
  }
}
