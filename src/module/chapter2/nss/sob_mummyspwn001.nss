//Spawns a mummy of random type when the sarcophagus is opened.

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 location lSpwn=GetLocation(GetNearestObjectByTag("wp_openspwn001"));
 int nRnd=d4();
 string sCritter="mummy00"+IntToString(nRnd);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==FALSE)
  {
   DelayCommand(0.3,ActionCreate(sCritter,lSpwn));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lSpwn);
   SpeakString("As you open the sarcophagus, a mummy leaps out and attacks!");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
