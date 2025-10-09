const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=d2();
 string sSpeak=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
  {
   if (!GetIsDead(OBJECT_SELF) && !IsInConversation(OBJECT_SELF) && !GetIsInCombat() && nRnd==2)
    SpeakString(sSpeak);
  }
}
