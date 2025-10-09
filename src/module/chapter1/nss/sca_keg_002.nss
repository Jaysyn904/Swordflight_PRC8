void main()
{
 object oPC=GetPCSpeaker();
 object oVial=GetItemPossessedBy(oPC,"poisonvial001");
 int nKilla;
 int nKillb=1;
 object oBandit=GetNearestObjectByTag("bandit005",OBJECT_SELF,1);

 DestroyObject(oVial);
 BlackScreen(oPC);

 for (nKilla=1; nKilla<=12; nKilla++)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oBandit);
   nKillb++;
   oBandit=GetNearestObjectByTag("bandit005",OBJECT_SELF,nKillb);
  }

 GiveXPToCreature(oPC,100); //8: 180, 6: 150 5: 125 4:100
 FadeFromBlack(oPC,FADE_SPEED_SLOW);
}
