void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
    {
        int nDR = d6(1);
        if (!IsInConversation(OBJECT_SELF))
        {
        switch (nDR)
        {
            case 1:
            SpeakString("Woe is me. Woe!");
            break;
            case 2:
            SpeakString("Doomed to wander these halls...");
            break;
            case 3:
            SpeakString("The master has cursed me. Thus he rewarded my loyalty.");
            break;
            case 4:
            SpeakString("How long has it been since I saw the sun?");
            break;
            case 5:
            SpeakString("If only I could walk once more among the living...");
            break;
            case 6:
            SpeakString("Lost in dreams. Dreams of despair...");
            break;
        }
        }
     }
}
