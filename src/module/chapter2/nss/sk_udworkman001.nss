void main()
{
 int nUser = GetUserDefinedEventNumber();

 if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
  {
   int nRnd=d2(1);

   if (!GetIsInCombat(OBJECT_SELF) && !IsInConversation(OBJECT_SELF) && GetLocalInt(OBJECT_SELF,"PCTALK") < 1)
    {
     switch (nRnd)
      {
       case 1:
       ActionSpeakString("What happened to my tools?");
       break;

       case 2:
       ActionSpeakString("What am I supposed to do now?");
       break;
      }
     }
  }
}
