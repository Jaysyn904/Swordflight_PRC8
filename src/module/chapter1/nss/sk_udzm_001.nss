//UserDefined Script for the Zombie Merchant

void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_PERCEIVE) // PERCEIVE
    {
     object oPC=GetLastPerceived();

     if (GetIsPC(oPC) && !GetIsEnemy(oPC) && !IsInConversation(OBJECT_SELF))
      {
       ActionSpeakString("Come, see my wares. The best prices you'll find anywhere in these ruins!");
      }
    }
}
