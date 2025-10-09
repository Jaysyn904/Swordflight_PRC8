void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nXP=GetJournalQuestExperience("j_ogredungeon");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oLich=GetObjectByTag("alhoon001");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 location lJump=GetLocation(GetObjectByTag("wp_alhoon002"));
 object oArea=GetObjectByTag("ar_nrcave005");
 int nCount=GetLocalInt(oArea,"LICHDEATH");
 location lSpwnA=GetLocation(GetObjectByTag("wp_alhoon003"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_alhoon004"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_alhoon005"));
 effect eWraith=EffectVisualEffect(VFX_FNF_SMOKE_PUFF);

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="antiteleport001" && nDone==FALSE)
  {
   AddJournalQuestEntry("j_ogredungeon",5,oPC);
   GiveXPToCreature(oPC,nXP/4);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (nCount < 1)
    {
     AssignCommand(oLich,ActionCastSpellAtObject(SPELL_MAGE_ARMOR,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
     AssignCommand(oLich,ActionCastSpellAtObject(SPELL_PREMONITION,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
     AssignCommand(oLich,ActionCastSpellAtObject(SPELL_ENERGY_BUFFER,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
     AssignCommand(oLich,ActionCastSpellAtObject(SPELL_DEATH_ARMOR,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
     AssignCommand(oLich,ActionCastSpellAtObject(SPELL_MINOR_GLOBE_OF_INVULNERABILITY,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
     AssignCommand(oLich,ActionCastSpellAtObject(SPELL_SPELL_MANTLE,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
     AssignCommand(oLich,JumpToLocation(lJump));
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lJump);
     DelayCommand(1.5,AssignCommand(oLich,SpeakString("You dare intrude into my home? For that you shall suffer eternally as an undead thrall.")));
     CreateObject(OBJECT_TYPE_CREATURE,"wraith001",lSpwnA,TRUE);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eWraith,lSpwnA);
     CreateObject(OBJECT_TYPE_CREATURE,"wraith001",lSpwnB,TRUE);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eWraith,lSpwnB);
     CreateObject(OBJECT_TYPE_CREATURE,"wraith001",lSpwnC,TRUE);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eWraith,lSpwnC);
    }

  }
}
