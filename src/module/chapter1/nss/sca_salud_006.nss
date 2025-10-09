void main()
{
 CreateItemOnObject("nw_it_msmlmisc23", GetPCSpeaker(),1);
 CreateItemOnObject("sildag001", GetPCSpeaker(),1);
 SetLocalInt(GetModule(), "RATPLOT",7);
 SetLocalInt(OBJECT_SELF, "PCTALK",3);
}
