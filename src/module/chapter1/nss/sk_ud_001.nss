void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
    {
        int iTalk = GetLocalInt(OBJECT_SELF, "PCTALK");

        if (iTalk == 0)

            ActionSpeakString("Welcome to the Shifting Sands Inn!");
    }
}
