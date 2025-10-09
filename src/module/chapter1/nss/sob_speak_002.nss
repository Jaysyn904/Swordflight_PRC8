//Has a door start a conversation when the player interacts with it.
//Place in OnFailToOpen Slot)

void main()
{
 object oPC=GetClickingObject();

 if (!IsInConversation(OBJECT_SELF))
  {
   ActionStartConversation(oPC);
  }
}
