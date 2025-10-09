void main()
{
 object oPC=GetPCSpeaker();
 object oLichA=GetObjectByTag("runedraco001");
 object oLichB=GetObjectByTag("teroz001");
 object oHasin=GetObjectByTag("hasin001");
 effect eFly=EffectDisappear();
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);

 if (GetLocalInt(OBJECT_SELF,"PCTALK")==1)
  {
   SetLocalInt(oHasin,"PCTALK",1);
   AddJournalQuestEntry("j_hasin",9,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFly,oLichA);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,GetLocation(oLichB));
   DestroyObject(oLichB,1.5);
  }
}
