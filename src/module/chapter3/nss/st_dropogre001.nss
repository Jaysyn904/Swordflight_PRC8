void main()
{
 object oPC=GetEnteringObject();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oDrop=GetObjectByTag("wp_ogredrop"+sID);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 object oPush=GetObjectByTag("wp_ogrepush"+sID);
 object oZar=GetObjectByTag("zarala001");
 object oNull=GetItemPossessedBy(oPC,"antiteleport001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ogredungeon");
 int nNull=GetLocalInt(OBJECT_SELF,"NULLTRAP");
 object oLightA=GetObjectByTag("sparkpurple203");
 object oLightB=GetObjectByTag("sparkpurple204");
 object oLightC=GetObjectByTag("sparkpurple205");
 object oLightD=GetObjectByTag("sparkpurple206");
 object oLightE=GetObjectByTag("sparkpurple207");
 object oLightF=GetObjectByTag("sparkpurple208");
 object oLightG=GetObjectByTag("sparkpurple209");
 object oLightH=GetObjectByTag("sparkpurple210");
 effect eDispel=EffectVisualEffect(VFX_FNF_DISPEL);

 if (!GetIsPC(oPC))
  return;

 if (nNull==TRUE)
  return;

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN && nQuest < 3)
  {
   AssignCommand(oPC,JumpToObject(oPush));
   FloatingTextStringOnCreature("You should have Zarala with you before proceeding further.",oPC);
  }

 else if (GetIsObjectValid(oNull))
  {
   if (sID=="001")
    {
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oLightA));
     DestroyObject(oLightA);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oLightB));
     DestroyObject(oLightB);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oLightC));
     DestroyObject(oLightC);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oLightD));
     DestroyObject(oLightD);
    }

   else if (sID=="002")
    {
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oLightE));
     DestroyObject(oLightE);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oLightF));
     DestroyObject(oLightF);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oLightG));
     DestroyObject(oLightG);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oLightH));
     DestroyObject(oLightH);
    }

   FloatingTextStringOnCreature("The magical fields forming the teleporation trap are dispelled",oPC);
   GiveXPToCreature(oPC,50);
   SetLocalInt(OBJECT_SELF,"NULLTRAP",TRUE);
  }

 else
  {
   FloatingTextStringOnCreature("Some magic strikes as you move between these lights, and you seem to be melting through the floor...",oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
   DelayCommand(1.0,AssignCommand(oPC,JumpToObject(oDrop)));
   DelayCommand(3.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC));
   DelayCommand(3.5,FloatingTextStringOnCreature("You have been magically transported downwards.",oPC));

   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ogredungeon") < 3)
    AddJournalQuestEntry("j_ogredungeon",3,oPC);
  }
}
