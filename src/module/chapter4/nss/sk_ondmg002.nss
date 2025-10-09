void main()
{
 object oSelf=OBJECT_SELF;
 string sName=GetName(oSelf);
 string sTag=GetStringRight(GetTag(oSelf),3);
 object oHealer=GetNearestObjectByTag("pl_heal"+sTag);
 float fDistance=GetDistanceBetween(oSelf,oHealer);

 if(GetIsObjectValid(oHealer) && fDistance < 25.01)
  {
   AssignCommand(oHealer,ActionCastSpellAtObject(SPELL_NEGATIVE_ENERGY_RAY,oSelf,METAMAGIC_NONE,TRUE));
   SpeakString("The orb shoots a healing ray of negative energy at "+sName+".");
  }

 ExecuteScript("nw_c2_default6",oSelf);
}
