void main()
{
 object oEnter=GetEnteringObject();
 int nType=GetObjectType(oEnter);
 int nAsc=GetAssociateType(oEnter);
 location lRock=GetLocation(GetNearestObjectByTag("wp_aqgspwn001"));
 location lGolem=GetLocation(GetNearestObjectByTag("wp_aqgspwn002"));
 effect eRock=EffectVisualEffect(VFX_COM_CHUNK_STONE_MEDIUM);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sSpwn=GetLocalString(OBJECT_SELF,"MYCRITTER");


 if (nDone==TRUE)
  return;

 if (nType != OBJECT_TYPE_CREATURE)
  return;

 if (GetIsPC(oEnter) || GetAssociateType(oEnter) != ASSOCIATE_TYPE_NONE)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,lRock);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_boulder002",lRock);
   CreateObject(OBJECT_TYPE_CREATURE,sSpwn,lGolem);
   FloatingTextStringOnCreature("What appeared to be a statue turns out to be a hostile creature!",oEnter,FALSE);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
