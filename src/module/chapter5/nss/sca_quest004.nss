#include "s_library002"

void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 object oMod=GetModule();
 object oZar=GetObjectByTag("zarala001");
 location lZar=GetLocation(oZar);
 object oSwordA=GetItemPossessedBy(oZar,"zefsword002");
 object oPack=GetItemPossessedBy(oZar,"zefadpkg001");
 object oSmith=GetObjectByTag("candlesmith001");
 effect eVisA=EffectVisualEffect(VFX_FNF_HOWL_WAR_CRY_FEMALE);
 effect eVisB=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 effect eVisC=EffectVisualEffect(VFX_FNF_ELECTRIC_EXPLOSION);
 effect eVisD=EffectVisualEffect(VFX_FNF_TIME_STOP);
 int nXP=GetJournalQuestExperience("j_zefad");
 int nBonus=60000/nLevel;
 int nReward=nXP+nBonus;
 location lQuord=GetLocation(GetObjectByTag("wp_quord001"));
 location lKrak=GetLocation(GetObjectByTag("wp_krakach001"));
 object oEncA=GetObjectByTag("enc_hunter103");

 object oSwordB=CreateItemOnObject("zefsword003",oZar);

 ActionPauseConversation();
 AssignCommand(oZar,PlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,11.0));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisA,lZar);
 DelayCommand(3.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,lZar));
 DelayCommand(7.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lZar));
 DelayCommand(10.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisD,lZar));
 DelayCommand(11.5,AssignCommand(oZar,ActionEquipItem(oSwordB,INVENTORY_SLOT_RIGHTHAND)));
 DelayCommand(12.5,AssignCommand(oZar,PlayAnimation(ANIMATION_FIREFORGET_VICTORY2)));
 DelayCommand(13.0,ActionResumeConversation());
 DestroyObject(oSwordA);
 DestroyObject(oPack);
 CreateObject(OBJECT_TYPE_CREATURE,"quord001",lQuord);
 CreateObject(OBJECT_TYPE_CREATURE,"krakach001",lKrak);
 SetEncounterActive(TRUE,oEncA);
 SetLocalInt(oSmith,"PCTALK",2);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 SetLocalFloat(oMod,"MAINQUEST",3.4);
 AddJournalQuestEntry("j_zefad",5,oPC);
 AddJournalQuestEntry("j_calimreturn",2,oPC);
 GiveXPToCreature(oPC,nReward);
 SetPlotFlag(oZar,FALSE);
 SetImmortal(oZar,FALSE);
 HireHench(oPC,oZar);
 SetLocalInt(oMod,"ZARALA",TRUE);
}
