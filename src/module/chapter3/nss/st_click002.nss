void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oRodA=GetItemPossessedBy(oPC,"stlnclstrod001");
 object oRodB=GetItemPossessedBy(oZar,"stlnclstrod001");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lJump=GetLocation(GetObjectByTag("wp_celestial002"));

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("This portal will return you to the Prime Material Plane, but you should not depart without Zarala.");

 else if (!GetIsObjectValid(oRodA) && !GetIsObjectValid(oRodB))
  SpeakString("This portal will return you to the Prime Material Plane, but you should not depart without the object you came to retrieve.");

 else
  {
   DelayCommand(3.3,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lJump));
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }

}
