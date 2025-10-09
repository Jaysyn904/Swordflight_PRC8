void main()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 int nRnd=Random(3)+1;

 if (sID=="1" || sID=="3" || sID=="5" || sID=="7")
    {
     switch (nRnd)
      {
       case 1:
       CreateItemOnObject("nw_it_mbracer005",oPC); //Bracers of Dexterity +4
       break;

       case 2:
       CreateItemOnObject("nw_it_mneck010",oPC); //Periapt of Wisdom +4
       break;

       case 3:
       CreateItemOnObject("nw_it_mring016",oPC); //Ring of Clear Thought +4
       break;
     }
    }
}
