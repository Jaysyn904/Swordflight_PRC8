//Has a placeable start a conversation when the player interacts with it.
//(Place in OnUsed Slot)
//Modified so it only works if placeable is locked.

void main()
{
 object oPC=GetLastUsedBy();

 if (!IsInConversation(OBJECT_SELF) && GetLocked(OBJECT_SELF))
  {
   ActionStartConversation(oPC);
  }
}
