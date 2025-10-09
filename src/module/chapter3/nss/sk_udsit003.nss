const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();

 if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
  {
   //ClearAllActions();
   if (!GetIsInCombat(OBJECT_SELF) && !IsInConversation(OBJECT_SELF))
    {
     //ActionPlayAnimation(ANIMATION_LOOPING_SIT_CROSS,1.0,99999999999999.9);
     ActionPlayAnimation(ANIMATION_LOOPING_MEDITATE,1.0,99999999999999.9);
    }
  }
}
