//Special OnDeath Script for Wagu in the Shifting Sands.
//Based on NW_C2_DEFAULT7
//For reference:
//RATPLOT 1: Enter Basement
//RATPLOT 2: Rats leave peacefully
//RATPLOT 3: All rats killed
//RATPLOT 4: Have conversed with Wagu
//RATPLOT 5: Wagu killed before talking to Salud
//RATPLOT 6: Wagu convinced to leave before talking to Salud
//RATPLOT 7: Talk to Salud after Wagu
//RATPLOT 8: Wagu killed after talking to Salud
//RATPLOT 9: Wagu otherwise dealt with after talking to Salud
//#include "x0_i0_spawncond"

void main()
{
    int nRat=GetLocalInt(GetModule(),"RATPLOT");
    object oPC=GetFirstPC();

    if (nRat <= 4)
    {
    AddJournalQuestEntry("j_rats",3,oPC);
    SetLocalInt(GetModule(),"RATPLOT",5);
    }

    if (nRat > 5)

    {
    AddJournalQuestEntry("j_rats",7,oPC);
    SetLocalInt(GetModule(),"RATPLOT",8);
    }

    // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);

    ExecuteScript("prc_npc_death", OBJECT_SELF);

    // NOTE: the OnDeath user-defined event does not
    // trigger reliably and should probably be removed
    //if(GetSpawnInCondition(NW_FLAG_DEATH_EVENT))
    //{
        //SignalEvent(OBJECT_SELF, EventUserDefined(1007));
    //}
}
