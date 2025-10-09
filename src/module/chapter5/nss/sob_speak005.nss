//Has a placeable start a conversation when the player interacts with it, while opening or activating at the same time.
//Place in OnUsed Slot.

void main()
{
 object oPC=GetLastUsedBy();

 if (!IsInConversation(OBJECT_SELF))
  {
   //AssignCommand(oPC,ClearAllActions(TRUE));
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   ActionStartConversation(oPC);
  }
}
