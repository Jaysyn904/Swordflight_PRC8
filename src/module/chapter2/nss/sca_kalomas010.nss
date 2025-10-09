void main()
{
 object oPC=GetPCSpeaker();
 object oKal=GetObjectByTag("kalomas001");
 object oZar=GetObjectByTag("zarala001");
 object oSword=GetItemPossessedBy(oKal,"zefsword001");
 //Galhadr Estate Setup
 object oHamad=GetObjectByTag("hamad001");
 object oNaf=GetObjectByTag("nafzaren001");
 object oNafpt=GetObjectByTag("wp_nafzaren001");
 object oTor=GetObjectByTag("toradak001");
 object oTorpt=GetObjectByTag("wp_toradak001");
 object oElcd=GetObjectByTag("elcalden001");
 object oElcdpt=GetObjectByTag("wp_elcalden001");
 object oKeb=GetObjectByTag("kebur001");
 object oKebpt=GetObjectByTag("wp_kebur001");
 object oGolspwnA=GetObjectByTag("wp_igolpt001");
 object oGolspwnB=GetObjectByTag("wp_igolpt002");
 object oGemrspwn=GetObjectByTag("wp_gemarak001");
 object oFasspwn=GetObjectByTag("wp_fasglir001");
 object oElerspwn=GetObjectByTag("wp_eleriwen001");
 object oSylspwn=GetObjectByTag("wp_sylenda001");
 object oMercspwnA=GetObjectByTag("wp_merc001");
 object oMercspwnB=GetObjectByTag("wp_merc002");
 object oMercspwnC=GetObjectByTag("wp_merc003");
 object oMercspwnD=GetObjectByTag("wp_merc004");
 object oMercspwnE=GetObjectByTag("wp_merc005");
 object oMercspwnF=GetObjectByTag("wp_merc006");
 object oMercspwnG=GetObjectByTag("wp_merc007");
 object oMercspwnH=GetObjectByTag("wp_merc008");
 object oMercspwnI=GetObjectByTag("wp_merc009");
 object oMercspwnJ=GetObjectByTag("wp_merc010");
 object oMercspwnK=GetObjectByTag("wp_merc011");
 object oMercspwnL=GetObjectByTag("wp_merc012");
 object oVrockspwnA=GetObjectByTag("wp_galdemon001");
 object oVrockspwnB=GetObjectByTag("wp_galdemon002");
 effect eVis=EffectBeam(VFX_BEAM_LIGHTNING,oKal,BODY_NODE_HAND);
 int nDamage=d10();
 int nHit=GetCurrentHitPoints(oPC);

 if (nDamage >= nHit)
  nDamage=0;

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oZar,2.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nDamage,DAMAGE_TYPE_SLASHING),oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 DestroyObject(oSword);
 CreateItemOnObject("zefsword002",oZar);
 //Setup Galhadr Estate
 SetLocalInt(oHamad,"PCTALK",5);
 DestroyObject(oNaf);
 DestroyObject(oTor);
 DestroyObject(oElcd);
 DestroyObject(oKeb);
 CreateObject(OBJECT_TYPE_CREATURE,"nafzaren002",GetLocation(oNafpt));
 CreateObject(OBJECT_TYPE_CREATURE,"koradak002",GetLocation(oTorpt));
 CreateObject(OBJECT_TYPE_CREATURE,"kebur002",GetLocation(oKebpt));
 CreateObject(OBJECT_TYPE_CREATURE,"elcalden002",GetLocation(oElcdpt));
 CreateObject(OBJECT_TYPE_CREATURE,"golemiron002",GetLocation(oGolspwnA));
 CreateObject(OBJECT_TYPE_CREATURE,"golemiron002",GetLocation(oGolspwnB));
 CreateObject(OBJECT_TYPE_CREATURE,"gemarak001",GetLocation(oGemrspwn));
 CreateObject(OBJECT_TYPE_CREATURE,"fasglir001",GetLocation(oFasspwn));
 CreateObject(OBJECT_TYPE_CREATURE,"eleriwen001",GetLocation(oElerspwn));
 CreateObject(OBJECT_TYPE_CREATURE,"sylenda001",GetLocation(oSylspwn));
 CreateObject(OBJECT_TYPE_CREATURE,"merc001",GetLocation(oMercspwnA));
 CreateObject(OBJECT_TYPE_CREATURE,"merc001",GetLocation(oMercspwnB));
 CreateObject(OBJECT_TYPE_CREATURE,"merc001",GetLocation(oMercspwnC));
 CreateObject(OBJECT_TYPE_CREATURE,"merc001",GetLocation(oMercspwnD));
 CreateObject(OBJECT_TYPE_CREATURE,"merc001",GetLocation(oMercspwnE));
 CreateObject(OBJECT_TYPE_CREATURE,"merc001",GetLocation(oMercspwnF));
 CreateObject(OBJECT_TYPE_CREATURE,"merc002",GetLocation(oMercspwnG));
 CreateObject(OBJECT_TYPE_CREATURE,"merc002",GetLocation(oMercspwnH));
 CreateObject(OBJECT_TYPE_CREATURE,"merc002",GetLocation(oMercspwnI));
 CreateObject(OBJECT_TYPE_CREATURE,"merc002",GetLocation(oMercspwnJ));
 CreateObject(OBJECT_TYPE_CREATURE,"merc002",GetLocation(oMercspwnK));
 CreateObject(OBJECT_TYPE_CREATURE,"merc002",GetLocation(oMercspwnL));
 CreateObject(OBJECT_TYPE_CREATURE,"vrock002",GetLocation(oVrockspwnA));
 CreateObject(OBJECT_TYPE_CREATURE,"vrock002",GetLocation(oVrockspwnB));
}
