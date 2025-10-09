void main()
{
 object oPC=GetPCSpeaker();
 effect eHit=EffectDamage(d4(),DAMAGE_TYPE_DIVINE);
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_S);
 object oHenchA=GetObjectByTag("zarala001");
  object oHenchH=GetObjectByTag("broadfoot001");
 object oHenchI=GetObjectByTag("broadfoot002");
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);

 switch (d3())
  {
   case 1:
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   break;

   case 2:
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   break;

   case 3:
   PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
   break;
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
  }

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
    {
     AssignCommand(oHenchA,JumpToObject(oPC));
    }

 if (GetAssociateType(oHenchH) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchH) > 10.0)
    {
     AssignCommand(oHenchH,JumpToObject(oPC));
    }

  if (GetAssociateType(oHenchI) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchI) > 10.0)
    {
     AssignCommand(oHenchI,JumpToObject(oPC));
    }
}
