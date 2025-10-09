void main()
{
 object oEnter=GetEnteringObject();
 object oSak=GetObjectByTag("sakos001");
 object oSpider=GetObjectByTag("specspider001");

 if (!GetIsPC(oEnter))
  return;

 if (!GetIsDead(oSpider) || !GetIsDead(oSak))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oSak);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oSpider);
  }
}
