void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 string sID=GetStringRight(GetTag(oSelf),1);
 location lSpwn=GetLocation(GetObjectByTag("pl_zatspwn00"+sID));
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=100-nPenalty;

 if (nXP < 25)
  {
   nXP=25;
  }

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_goldchest001",lSpwn);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwn);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(oSelf,"PCTALK",2);
}
