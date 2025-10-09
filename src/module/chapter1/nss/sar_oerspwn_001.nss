#include "nw_i0_plot"

void main()
{
 object oEnter=GetEnteringObject();
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nZar=GetLocalInt(GetModule(),"ZARPLOT");

 if (GetIsPC(oEnter) && nRspwn < 1)
  {
   SetLocalInt(GetModule(),"RESPAWN",1);
  }

 if (GetIsPC(oEnter) && nZar==2)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oEnter)), oEnter);
   RemoveEffects(oEnter);
   AddJournalQuestEntry("j_guard",3,oEnter);
  }

 if (!GetIsPC(oEnter) && GetTag(oEnter)=="zarala001" && GetLocalInt(OBJECT_SELF,"ONCEDONE") == FALSE)
  {
    AssignCommand(oEnter,DelayCommand(2.0,SpeakString
   ("This...this is the plane of air, isn't it? It's a strange place...yet it somehow feels familiar.")));
    SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
