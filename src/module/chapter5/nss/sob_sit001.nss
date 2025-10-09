void main()
{
 object oPC=GetLastUsedBy();
 object oThrone=OBJECT_SELF;
 effect eVis=EffectVisualEffect(VFX_IMP_MAGIC_RESISTANCE_USE);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nBlk=GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC);
 int nGood=GetGoodEvilValue(oPC);
 int nEvil=100-nGood;
 int nXP=100+(nBlk*50)+(nEvil*10);
 int nAlign=GetAlignmentGoodEvil(oPC);
 effect eHit=EffectDamage(nGood,DAMAGE_TYPE_DIVINE);

 if (!GetIsObjectValid(GetSittingCreature(oThrone)) && GetIsPC(oPC))
  {
   AssignCommand(oPC,ActionSit(oThrone));

   if (nDone==FALSE)
    {
     if (nBlk > 1)
     {
      SpeakString("As you sit on the throne, you sense that your powers as a Blackguard, especially those related to commanding fiends, have increased.");
     }

     else
      {
       SpeakString("Sitting on the throne may have increased your powers somewhat, but as you are not a Blackguard, you are not sure the effect was that significant.");
      }

     if (nAlign != ALIGNMENT_EVIL)
      {
       SendMessageToPC(oPC,"The throne seems to react badly to the presence of someone not evil-aligned.");
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
       PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
      }

     GiveXPToCreature(oPC,nXP);
     SetLocalInt(GetModule(),"FIENDBOOST",1);
     AddJournalQuestEntry("j_blkthrone",4,oPC);
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
    }

   else
    {
     SpeakString("Sitting on the throne again seems to have no special effect.");
    }
  }
}
