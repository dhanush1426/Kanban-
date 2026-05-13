$PBExportHeader$w_main.srw
forward
global type w_main from window
end type
type mdi_1 from mdiclient within w_main
end type
type mdirbb_1 from ribbonbar within w_main
end type
type mditbb_1 from tabbedbar within w_main
end type
type st_user from statictext within w_main
end type
type rbb_1 from ribbonbar within w_main
end type
end forward

global type w_main from window
integer width = 3378
integer height = 1484
boolean titlebar = true
string title = "Kanban Task"
string menuname = "my_menu"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
windowtype windowtype = mdi!
windowstate windowstate = maximized!
long backcolor = 67108864
string icon = "AppIcon!"
boolean center = true
event ue_resize ( )
mdi_1 mdi_1
mdirbb_1 mdirbb_1
mditbb_1 mditbb_1
st_user st_user
rbb_1 rbb_1
end type
global w_main w_main

forward prototypes
public subroutine of_menuitemclicked (long itemhandle, long index, long subindex)
public subroutine of_closewindow (string as_type)
end prototypes

event ue_resize();mdi_1.x = this.workspacex() 

mdi_1.y = this.workspacey()  +  rbb_1.height 		// + 4									 

mdi_1.height = this.workspaceHeight() - rbb_1.height // - 4	

mdi_1.width  = this.workspaceWidth()

rbb_1.width = this.workspaceWidth()

window lw_base

lw_base  = this.getactivesheet( )

if isvalid(lw_base)  then 

	IF lw_base.windowstate <> Maximized! THEN lw_base.windowstate = Maximized!

end if


end event

public subroutine of_menuitemclicked (long itemhandle, long index, long subindex);RibbonMenu 					lr_Menu
RibbonMenuItem			lr_MenuItem
integer								li_return
string									ls_text
 
li_return = rbb_1.getmenubybuttonhandle(itemhandle,lr_Menu)
if li_return = 1 then
	li_return = lr_Menu.getitem(index, lr_MenuItem)
	if li_return = 1 then
		ls_text = lr_MenuItem.text 
		Choose case ls_text			
			case "Sprint Master"
				//Messagebox("Info","sprints called")
				opensheetwithparm(w_sprint_master,"sprint_master",w_main,1,layered!)
			case "Users Master"
				opensheetwithparm(w_users,"sprint_master",w_main,1,layered!)
			case "Kanban Board"
				opensheetwithparm(w_kanban,"sprint_master",w_main,1,layered!)
			case "Backlog Screen"
				opensheetwithparm(w_backlog,"sprint_master",w_main,1,layered!)
			case "Report Screen"
				opensheetwithparm(w_reports,"sprint_master",w_main,1,layered!)
		End Choose		
	end if 
end if 

 
 
end subroutine

public subroutine of_closewindow (string as_type);w_main		lw_base
string 			ls_title
 
lw_base  = this.getactivesheet( )
if IsValid(lw_base) then 
	//Get current window title
	ls_title = lw_base.title				
	If as_type = "closeall" then			
		do 
			Close(lw_base)
			lw_base = this.getfirstsheet()			
		Loop while IsValid(lw_base)
	else 
		Close(lw_base)
	end if
end if 
end subroutine

on w_main.create
if this.MenuName = "my_menu" then this.MenuID = create my_menu
this.mdi_1=create mdi_1
this.mditbb_1=create mditbb_1
this.mdirbb_1=create mdirbb_1
this.st_user=create st_user
this.rbb_1=create rbb_1
this.Control[]={this.mdi_1,&
this.mditbb_1,&
this.mdirbb_1,&
this.st_user,&
this.rbb_1}
end on

on w_main.destroy
if IsValid(MenuID) then destroy(MenuID)
destroy(this.mdi_1)
destroy(this.mdirbb_1)
destroy(this.mditbb_1)
destroy(this.st_user)
destroy(this.rbb_1)
end on

event open;This.Title = "Kanban Task | User: " + gs_logged_user + &
             " (" + gnv_role + ")"
ribboncategoryitem lr_category
rbb_1.importfromxmlfile("ribbon.xml")

rbb_1.getactivecategory(lr_Category)
//rbb_1.SetItemTextByTag("LoggedUser", "Logged: " + gs_logged_user)



end event

event resize;this.event ue_resize( )
if sizetype  = 1 then	//minimized!
//	this.event ue_tray()
end if

end event

type mdi_1 from mdiclient within w_main
long BackColor=268435456
end type

type mdirbb_1 from ribbonbar within w_main
int X=0
int Y=0
int Width=0
int Height=596
end type

type mditbb_1 from tabbedbar within w_main
int X=0
int Y=0
int Width=0
int Height=104
end type

type st_user from statictext within w_main
boolean visible = false
integer x = 2587
integer y = 852
integer width = 402
integer height = 84
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
boolean focusrectangle = false
end type

type rbb_1 from ribbonbar within w_main
event ue_menusprintclicked ( long al_handle )
event ue_menuusersclicked ( long a_handle )
event ue_menukanbanclicked ( long a_handle )
event ue_menubacklogclicked ( long a_handle )
event ue_menureportclicked ( long a_handle )
event ue_buttonhistoryclicked ( long a_handle )
event ue_menuitemclicked ( long itemhandle,  long index,  long subindex )
event ue_smallbuttonclicked ( long itemhandle )
event ue_printpdf ( long a_handle )
event ue_printexcel ( long a_handle )
event ue_logoutclicked ( long a_handle )
integer width = 3342
integer height = 492
long backcolor = 15132390
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
end type

event ue_menusprintclicked(long al_handle);//Messagebox("Info","Sprint is clicked")
//OpenSheet(w_sprint_master, Parent, 1, Layered!)
opensheetwithparm(w_sprint_master,"sprint_master",parent,1,layered!)

end event

event ue_menuusersclicked(long a_handle);//Messagebox("Info","Sprint is clicked")
//OpenSheet(w_sprint_master, Parent, 1, Layered!)
IF gnv_role <> "Admin" THEN
    MessageBox("Access Denied", "Only Admin can access Users Master.")
    RETURN
END IF

opensheetwithparm(w_users,"users Master",parent,1,layered!)

end event

event ue_menukanbanclicked(long a_handle);opensheetwithparm(w_kanban,"Kanban Board",parent,1,layered!)
end event

event ue_menubacklogclicked(long a_handle);opensheetwithparm(w_backlog,"Backlog Screen",parent,1,layered!)
end event

event ue_menureportclicked;Integer li_return 
RibbonCategoryItem lr_Category
li_Return = rbb_1.GetCategoryByIndex (2, lr_Category)
If li_Return = 1 Then

 li_Return = rbb_1.SetActiveCategory (lr_Category.ItemHandle)
end if 
opensheetwithparm(w_reports,"Reports Screen",parent,1,layered!)

end event

event ue_buttonhistoryclicked(long a_handle);return 
end event

event ue_menuitemclicked(long itemhandle, long index, long subindex);// ue_menuitemclicked (long itemhandle, long index)
//messagebox("Info","event triggered")
of_menuitemclicked(itemhandle,index,subindex)
end event

event ue_smallbuttonclicked(long itemhandle);ribbonsmallbuttonitem lr_button
integer li_ret
string ls_tag
li_ret = rbb_1.getsmallbutton(itemhandle,lr_button)
if li_ret = 1 then
	ls_tag = lr_button.tag
	choose case lower(trim(ls_tag))
	case "closeall"
		parent.of_closewindow("closeall")
	case "close"
		parent.of_closewindow("close")
end choose

end if 
end event

event ue_printpdf(long a_handle);window lw_sheet
w_reports lw_reports
string ls_classname

IF IsValid(w_main) THEN

    lw_sheet = w_main.GetActiveSheet()

    IF IsValid(lw_sheet) THEN

        ls_classname = lw_sheet.ClassName()

        IF ls_classname = "w_reports" THEN
			  lw_reports = lw_sheet
			  string ls_path, ls_file, ls_fullname

			GetFileSaveName("Export to PDF", ls_path, ls_file, "pdf", "PDF Files (*.pdf)|*.pdf")

			IF ls_file <> "" THEN
    				ls_fullname = ls_path 
					// Optional but recommended for clean PDF
   				lw_reports. dw_1.Modify("DataWindow.Print.Preview=No")
			       lw_reports.dw_1.SaveAs(ls_fullname, PDF!, TRUE)
			END IF
	ELSE
         MessageBox("Info", "Active screen is: " + ls_classname)
   END IF

    ELSE
        MessageBox("Info", "No Active Sheet Found")
    END IF

ELSE
    MessageBox("Error", "Frame is not valid.")
END IF



end event

event ue_printexcel(long a_handle);window lw_sheet
w_reports lw_reports
string ls_classname

IF IsValid(w_main) THEN

    lw_sheet = w_main.GetActiveSheet()

    IF IsValid(lw_sheet) THEN

        ls_classname = lw_sheet.ClassName()

        IF ls_classname = "w_reports" THEN
            string ls_path, ls_file, ls_fullname

				GetFileSaveName("Export to Excel", ls_path, ls_file, "xlsx", "Excel Files (*.xlsx)|*.xlsx")

				IF ls_file <> "" THEN
    				ls_fullname = ls_path
    				lw_reports.dw_1.SaveAs(ls_fullname, Excel!, TRUE)
				END IF
				 ELSE
            MessageBox("Info", "Active screen is: " + ls_classname)
        		END IF

    ELSE
        MessageBox("Info", "No Active Sheet Found")
    END IF

ELSE
    MessageBox("Error", "Frame is not valid.")
END IF

end event

event ue_logoutclicked(long a_handle);IF MessageBox("Logout", "Are you sure you want to logout?", Question!, YesNo!) = 1 THEN
    
    gnv_role = ""
    gs_logged_user = ""

//    Close(parent)
	open(w_login)
	 Close(parent)
else
	return
END IF

end event

event categoryselectionchanged;//Messagebox("Info","active category is: "+ string(lr_category))
end event

