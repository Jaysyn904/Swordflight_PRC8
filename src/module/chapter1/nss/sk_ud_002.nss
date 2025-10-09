void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
    {
        int nTalk = GetLocalInt(OBJECT_SELF, "PCTALK");
        int ndra = d4(1);
        int ndrb = d2(1);
        if (nTalk==0 && ndrb==2 && !IsInConversation(OBJECT_SELF))
        {
        switch (ndra)
        {
            case 1:
            ActionSpeakString("What a disaster! I'm doomed!");
            break;
            case 2:
            ActionSpeakString("Oh dear! What will I do?");
            break;
            case 3:
            ActionSpeakString("I must find the book! But how?");
            break;
            case 4:
            ActionSpeakString("How can I ever explain this to the Master?");
            break;
        }
        }
     }
}
