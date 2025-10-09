void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oPC=GetEnteringObject();
 location lSpawnA=GetLocation(GetObjectByTag("ruinfoespawn001"));
 effect eSpawn=EffectVisualEffect(VFX_FNF_SUMMON_GATE);

 if (GetIsPC(oPC) && GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpawn,lSpawnA);
   DelayCommand(2.0,ActionCreate("invinciblefoe001",lSpawnA));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
