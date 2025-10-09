void main()
{
 object oPC=GetPCSpeaker();
 location lSpwn=GetLocation(GetObjectByTag("wp_arcquest003"));
 effect eVis=EffectVisualEffect(VFX_COM_CHUNK_STONE_MEDIUM);
 effect eSong=EffectVisualEffect(VFX_DUR_BARD_SONG);
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 50;
 int nXP=250-nPenalty;

 if (nXP < 15)
  {
   nXP=15;
  }

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bardchest001",lSpwn,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eSong,lSpwn,3.0);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
