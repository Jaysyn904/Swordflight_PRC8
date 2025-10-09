//Has a placeable start a conversation when the player interacts with it, provided it is still locked.
//Place in OnUsed Slot.

void main()
{
 object oPC=GetLastUsedBy();

 if (!IsInConversation(OBJECT_SELF) && GetLocked(OBJECT_SELF))
  {
   ActionStartConversation(oPC);
  }
}
