void main()
{
 object oPC=GetPCSpeaker();
 effect ePlague=EffectDisease(DISEASE_SOLDIER_SHAKES);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePlague,oPC);
 SendMessageToPC(oPC,"Interacting with these diseased corpses exposes you to disease as well.");

 if (nTalk < 1)
  {
   GiveXPToCreature(oPC,24+d6());
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
