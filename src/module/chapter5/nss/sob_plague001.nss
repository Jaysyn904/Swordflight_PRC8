void main()
{
 object oPC=GetLastOpenedBy();
 effect ePlague=EffectDisease(DISEASE_SOLDIER_SHAKES);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePlague,oPC);
 SendMessageToPC(oPC,"Interacting with these diseased corpses exposes you to disease as well.");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,24+d6());
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
