void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nQuest=GetLocalInt(GetModule(),"ORCQUEST");
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE && nQuest > 3)
  {
   AmbientSoundChangeDay(oSelf,50);
   AmbientSoundChangeNight(oSelf,54);
   MusicBackgroundChangeDay(oSelf,TRACK_HOTU_HELLFROZEOVER);
   MusicBackgroundChangeNight(oSelf,TRACK_HOTU_HELLFROZEOVER);
   MusicBattleChange(oSelf,TRACK_HOTU_BATTLE_HELL);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
