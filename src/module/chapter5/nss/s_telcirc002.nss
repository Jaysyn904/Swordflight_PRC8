void main()
{
 object oPC=GetFirstPC();
 location lPC=GetLocation(oPC);
 object oArea=GetArea(oPC);
 int nActiveA=GetLocalInt(oArea,"TELACTIVEA");
 int nActiveD=GetLocalInt(GetModule(),"TELACTIVED");
 int nActiveE=GetLocalInt(GetModule(),"TELACTIVEE");
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL);
 int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nCheck=nSpcft+d20();
 object oZar=GetObjectByTag("zarala001");

 if (nActiveA==FALSE)
  return;

 if (nActiveD==TRUE)
  return;

 object oCirc=CreateObject(OBJECT_TYPE_PLACEABLE,"pl_arccircle003",lPC,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lPC);
 FloatingTextStringOnCreature("A magical circle of some sort materializes near you. It might be part of some defence you have triggered, and staying near it could be dangerous.",oPC);

 if (nCheck > 40)
  SetDescription(oCirc,"A complex series of runes form this arcane circle. From your knowledge of spellcraft, you conclude that the circle will teleport you away if you stay close to it. You also conclude that it cannot remain here indefinitely, but will vanish itself in 30 seconds or so.");

 if (nActiveE==1 && GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oZar,SpeakString("It seems these circles will teleport us away if we are too close to them. We should probably avoid them?"));
   SetLocalInt(GetModule(),"TELACTIVEE",2);
  }

 DelayCommand(15.0,ExecuteScript("s_telcirc002",oArea));
}
