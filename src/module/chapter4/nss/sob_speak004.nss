//Has a placeable start a conversation when the player interacts with it, but only if it is locked.
//Place in OnUsed Slot.

void main()
{
  object oPC=GetLastUsedBy();

 if (!IsInConversation(OBJECT_SELF) && GetLocked(OBJECT_SELF))
  {
   ActionStartConversation(oPC);
  }
}
