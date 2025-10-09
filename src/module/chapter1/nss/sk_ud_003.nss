void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
    {
        int iCombat = GetIsInCombat(OBJECT_SELF);
        int idra = d3(1);
        int idrb = d2(1);
        if (iCombat==FALSE && !IsInConversation(OBJECT_SELF) && idrb==2)
        {
        switch (idra)
        {
            case 1:
            ActionPlayAnimation(ANIMATION_FIREFORGET_DRINK,1.0);
            ActionSpeakString("More ale over here!");
            break;
            case 2:
            ActionSpeakString("What could be better than fighting in a noble cause?");
            break;
            case 3:
            ActionSpeakString("Here's to ale in one's mug, and monster blood on one's axe!");
            ActionPlayAnimation(ANIMATION_FIREFORGET_DRINK,1.0);
            break;
        }
        }
     }
}
