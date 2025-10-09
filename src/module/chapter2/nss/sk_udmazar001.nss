//const int EVENT_USER_DEFINED_PRESPAWN = 1510;
//const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 int nTalk=GetLocalInt(oSelf,"PCTALK");
 int nRndA=d4(1);
 int nRndB=d3(1);

 if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
  {
   if (nTalk==0 && nRndB != 3 && !IsInConversation(oSelf) && !GetIsInCombat(oSelf))
    {
     switch (nRndA)
      {
       case 1:
       ActionSpeakString("This is most unfortunate. Most unfortunate.");
       break;

       case 2:
       ActionSpeakString("Most annoying, cut off from the lower sections of my tower like this.");
       break;

       case 3:
       ActionSpeakString("I suppose I shall be forced to hire some mercenaries. Such a nuisance.");
       break;

       case 4:
       ActionSpeakString("My wards should keep the problem contained to the tower...for now.");
       break;
      }
    }
  }
}
