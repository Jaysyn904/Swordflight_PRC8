void main()
{
 object oPC=GetPCSpeaker();
 object oSpwnA=GetObjectByTag("wp_zaggolem101");
 object oSpwnB=GetObjectByTag("wp_zaggolem101");
 object oSpwnC=GetObjectByTag("wp_zaggolem101");
 object oEncA=GetObjectByTag("enc_zaggoblin101");
 object oEncB=GetObjectByTag("enc_zaggoblin101");
 object oEncC=GetObjectByTag("enc_zaggoblin101");
 int nXP=25;

 if (GetEncounterActive(oEncA) && GetEncounterActive(oEncB) && GetEncounterActive(oEncC))
  {
   nXP=200;
  }

 GiveXPToCreature(oPC,nXP);
 CreateObject(OBJECT_TYPE_CREATURE,"golbone101",GetLocation(oSpwnA),TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"golbone101",GetLocation(oSpwnB),TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"golbone101",GetLocation(oSpwnC),TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
