//Has a door start a conversation when the player interacts with it.
//Place in OnFailToOpen Slot or OnAreaTransitionClick Slot)

void main()
{
 object oPC=GetClickingObject();

 if (!IsInConversation(OBJECT_SELF))
  {
   //AssignCommand(oPC,ClearAllActions(TRUE));
   ActionStartConversation(oPC);
  }
}
