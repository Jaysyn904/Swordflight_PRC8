void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("nw_it_mpotion001",oPC,4);
 CreateItemOnObject("nw_it_mpotion020",oPC,2);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
