void main()
 {
  int nUser=GetUserDefinedEventNumber();

  if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
   {
    int nRndA=d2();
    int nRndB=Random(4);

    if (GetIsInCombat(OBJECT_SELF) || IsInConversation(OBJECT_SELF) || nRndA==2)
     return;

    switch (nRndB)
     {
      case 0:
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_PLEADING,1.0,3.0);
      ActionSpeakString("Woe! Woe to you sinners and unbelievers! Repent before it is too late!");
      break;

      case 1:
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_FORCEFUL,1.0,3.0);
      ActionSpeakString("Soon our doom will be at hand, and sinners will burn in the flames of the hells!");
      break;

      case 2:
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_FORCEFUL,1.0,3.0);
      ActionSpeakString("Just as Netheril was destroyed for its pride, so shall we be!");
      break;

      case 3:
      ActionPlayAnimation(ANIMATION_LOOPING_TALK_PLEADING,1.0,3.0);
      ActionSpeakString("Do you think the gods will ignore our sins forever? Destruction is imminent!");
      break;
     }
   }
 }
