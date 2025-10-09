void main()
{
 object oPC=GetLastUsedBy();
 object oZag=GetObjectByTag("zagash001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oBlastA=GetObjectByTag("pl_zagblast101");
 object oBlastB=GetObjectByTag("pl_zagblast102");
 object oBlastC=GetObjectByTag("pl_zagblast103");
 object oBlastD=GetObjectByTag("pl_zagblast104");
 object oBlastE=GetObjectByTag("pl_zagblast105");
 object oBlastF=GetObjectByTag("pl_zagblast106");
 object oBlastG=GetObjectByTag("pl_zagblast107");
 object oBlastH=GetObjectByTag("pl_zagblast108");
 object oBlastI=GetObjectByTag("pl_zagblast109");
 object oBlastJ=GetObjectByTag("pl_zagblast110");
 object oBlastK=GetObjectByTag("pl_zagblast111");
 object oBlastL=GetObjectByTag("pl_zagblast112");
 object oBlastM=GetObjectByTag("pl_zagblast113");
 object oBlastN=GetObjectByTag("pl_zagblast114");

 if (nDone==TRUE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("The lever no longer appears to do anything.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

   if (GetIsObjectValid(oZag) && !GetIsDead(oZag) && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
    {
     AssignCommand(oZag,SpeakString("That should teach those scum the folly of invading my home."));
    }


   AssignCommand(oBlastA,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastA),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastB,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastB),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastC,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastC),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastD,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastD),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastE,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastE),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastF,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastF),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastG,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastG),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastH,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastH),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastI,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastI),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastJ,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastJ),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastK,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastK),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastL,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastL),METAMAGIC_EMPOWER,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastM,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastM),METAMAGIC_NONE,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
   AssignCommand(oBlastN,ActionCastSpellAtLocation
   (SPELL_NEGATIVE_ENERGY_BURST,GetLocation(oBlastN),METAMAGIC_NONE,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));

   PlaySound("al_mg_crystalev1");
   GiveXPToCreature(oPC,100);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
