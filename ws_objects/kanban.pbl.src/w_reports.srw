$PBExportHeader$w_reports.srw
forward
global type w_reports from window
end type
type st_2 from statictext within w_reports
end type
type st_1 from statictext within w_reports
end type
type ddlb_users from dropdownlistbox within w_reports
end type
type dw_1 from datawindow within w_reports
end type
end forward

global type w_reports from window
integer width = 7520
integer height = 2352
boolean titlebar = true
string title = "Tasks Report"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
windowstate windowstate = maximized!
long backcolor = 16777215
string icon = "AppIcon!"
boolean center = true
st_2 st_2
st_1 st_1
ddlb_users ddlb_users
dw_1 dw_1
end type
global w_reports w_reports

type variables
DataStore ids_users
string is_user_name[]
long   il_user_id[]

end variables

on w_reports.create
this.st_2=create st_2
this.st_1=create st_1
this.ddlb_users=create ddlb_users
this.dw_1=create dw_1
this.Control[]={this.st_2,&
this.st_1,&
this.ddlb_users,&
this.dw_1}
end on

on w_reports.destroy
destroy(this.st_2)
destroy(this.st_1)
destroy(this.ddlb_users)
destroy(this.dw_1)
end on

event open;dw_1.SetTransObject(SQLCA)
dw_1.Retrieve()
ddlb_users.Clear()

ddlb_users.additem("All Users")
DataStore ds_users
ds_users = CREATE DataStore
ds_users.DataObject = "dddw_users"
ds_users.SetTransObject(SQLCA)

integer li_rc
li_rc = ds_users.Retrieve()

IF li_rc > 0 THEN
    long i
    string ls_user

    FOR i = 1 TO ds_users.RowCount()
        ls_user = ds_users.GetItemString(i, "user_name")
        ddlb_users.AddItem(ls_user)
    NEXT
END IF

DESTROY ds_users

end event

type st_2 from statictext within w_reports
integer x = 489
integer y = 268
integer width = 247
integer height = 108
integer textsize = -13
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 553648127
string text = "Users :"
boolean focusrectangle = false
end type

type st_1 from statictext within w_reports
integer x = 471
integer y = 56
integer width = 1321
integer height = 152
integer textsize = -18
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 16777215
string text = "Assigned Tasks Report"
boolean focusrectangle = false
end type

type ddlb_users from dropdownlistbox within w_reports
integer x = 750
integer y = 272
integer width = 837
integer height = 400
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event selectionchanged;string ls_user
long ll_row

ls_user = ddlb_users.Text

dw_1.SetRedraw(FALSE)

// Reload full data first
dw_1.Retrieve()

IF ls_user <> "All Users" THEN
    FOR ll_row = dw_1.RowCount() TO 1 STEP -1
        IF dw_1.GetItemString(ll_row, "kanban_user_assigned_to") <> ls_user THEN
            dw_1.DeleteRow(ll_row)
        END IF
    NEXT
END IF

dw_1.SetRedraw(TRUE)

end event

type dw_1 from datawindow within w_reports
integer x = 475
integer y = 456
integer width = 5102
integer height = 1236
integer taborder = 10
string title = "none"
string dataobject = "d_user_reports"
boolean vscrollbar = true
boolean livescroll = true
end type

