//Set Creature as raiseable
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   SetIsDestroyable(FALSE, TRUE, TRUE);
  }
}
