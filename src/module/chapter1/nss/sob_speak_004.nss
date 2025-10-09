//Has a door give a message when it cannot be opened.(Place in OnFailToOpen Slot)
//Or has a placeable give a message when interacted with (Place in OnUsed Slot)
//Modified so it only does so once
void main()
{
 if (GetLocalInt(OBJECT_SELF,"SPOKEN")==FALSE)
  {
   SpeakOneLinerConversation();
   SetLocalInt(OBJECT_SELF,"SPOKEN",TRUE);
  }
}
