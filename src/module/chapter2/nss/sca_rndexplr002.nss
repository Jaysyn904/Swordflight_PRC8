void main()
{
 object oPC=GetPCSpeaker();
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 string sArea=GetTag(GetArea(oPC));
 string sID=GetStringRight(sArea,1);
 int nID=StringToInt(sID);
 int nRnd=Random(4)+2;
 object oJump;

 if (nID==nRnd) //&& sArea != "darkclmprt301"
  {
   nRnd=nRnd+1;
  }

 if (nRnd > 5)
  {
   nRnd=Random(3)+2;
  }

 string sRnd=IntToString(nRnd);

 if (nDir==1)
  {
   oJump=GetObjectByTag("wp_rndcaveS00"+sRnd);
  }

 else if (nDir==2)
  {
   oJump=GetObjectByTag("wp_rndcaveW00"+sRnd);
  }

 else if (nDir==3)
  {
   oJump=GetObjectByTag("wp_rndcaveN00"+sRnd);
  }

 else if (nDir==4)
  {
   oJump=GetObjectByTag("wp_rndcaveE00"+sRnd);
  }

 SetLocalInt(GetModule(),"RNDCHECKA",FALSE);
 AssignCommand(oPC,JumpToObject(oJump));
 DelayCommand(3.0,FloatingTextStringOnCreature("You wander through caves and tunnels, eventually coming to this section.",oPC));
}
