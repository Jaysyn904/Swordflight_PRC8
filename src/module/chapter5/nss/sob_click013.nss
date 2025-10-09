void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_abyssD");

 if (nQuest < 1)
  SpeakString("It might be a good idea to investigate the nearby pillar before going through the portal.");

 else if (nQuest==4)
  SpeakString("While you can still see swirling magical energies, it is no longer possible to actually transit this portal. It should completely disappear with the passage of time.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
