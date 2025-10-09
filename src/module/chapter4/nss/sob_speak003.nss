//Has a placeable start a conversation when the player interacts with it.
//Place in OnUsed Slot.

void main()
{
 object oPC=GetLastUsedBy();

 if (!IsInConversation(OBJECT_SELF))
  {
   //AssignCommand(oPC,ClearAllActions(TRUE));
   ActionStartConversation(oPC);
  }
}
