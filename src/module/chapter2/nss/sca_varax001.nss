void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 int nJournal=GetJournalQuestExperience("j_descamp");
 int nXP=(nJournal/2)+75;
 object oSelf=OBJECT_SELF;
 effect eFly=EffectDisappear();
 object oPort=GetObjectByTag("pl_desport001");

 GiveXPToCreature(oPC,nXP);
 SpeakString("You resolved your encounter with Varaxazh'kalvzor peacefully.");
 AddJournalQuestEntry("j_descamp",8,oPC);
 SetLocalInt(oPort,"PCTALK",1);
 DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eFly,oSelf));
}
