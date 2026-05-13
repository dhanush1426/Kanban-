$PBExportHeader$w_sprint.srw
forward
global type w_sprint from window
end type
type cb_2 from commandbutton within w_sprint
end type
type cb_1 from commandbutton within w_sprint
end type
type dw_sprint from datawindow within w_sprint
end type
end forward

global type w_sprint from window
integer width = 3195
integer height = 1468
boolean titlebar = true
string title = "Sprint Master"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
windowstate windowstate = maximized!
long backcolor = 67108864
string icon = "AppIcon!"
boolean center = true
cb_2 cb_2
cb_1 cb_1
dw_sprint dw_sprint
end type
global w_sprint w_sprint

on w_sprint.create
this.cb_2=create cb_2
this.cb_1=create cb_1
this.dw_sprint=create dw_sprint
this.Control[]={this.cb_2,&
this.cb_1,&
this.dw_sprint}
end on

on w_sprint.destroy
destroy(this.cb_2)
destroy(this.cb_1)
destroy(this.dw_sprint)
end on

event open;dw_sprint.SetTransObject(SQLCA)
dw_sprint.Retrieve()

end event

type cb_2 from commandbutton within w_sprint
integer x = 1321
integer y = 896
integer width = 402
integer height = 112
integer taborder = 20
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Save"
end type

event clicked;integer li_ret
long    ll_row
date    ld_start, ld_end

// Validate required columns
li_ret = dw_sprint.AcceptText()
IF li_ret <> 1 THEN RETURN

FOR ll_row = 1 TO dw_sprint.RowCount()

   // Validate sprint name
   IF IsNull(dw_sprint.GetItemString(ll_row, "sprint_name")) OR &
      Trim(dw_sprint.GetItemString(ll_row, "sprint_name")) = "" THEN
      MessageBox("Validation","Sprint name is required")
      dw_sprint.SetRow(ll_row)
      RETURN
   END IF

   // Validate dates
   ld_start = dw_sprint.GetItemDate(ll_row, "start_date")
   ld_end   = dw_sprint.GetItemDate(ll_row, "end_date")

   IF ld_end < ld_start THEN
      MessageBox("Validation","End date cannot be before start date")
      dw_sprint.SetRow(ll_row)
      RETURN
   END IF

NEXT

// Update database
IF dw_sprint.Update() <> 1 THEN
   MessageBox("Error","Failed to save sprint data")
   ROLLBACK USING SQLCA;
   RETURN
END IF

COMMIT USING SQLCA;
MessageBox("Success","Sprint data saved successfully")

end event

type cb_1 from commandbutton within w_sprint
integer x = 475
integer y = 896
integer width = 402
integer height = 112
integer taborder = 20
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "New"
end type

event clicked;long ll_row
date ld_start, ld_end

ll_row = dw_sprint.InsertRow(0)
// Calculate dates
ld_start = Today()
ld_end   = RelativeDate(ld_start, 14)

// Default values
dw_sprint.SetItem(ll_row, "is_active", 1)
dw_sprint.SetItem(ll_row, "start_date", ld_start)
dw_sprint.SetItem(ll_row, "end_date", ld_end)

dw_sprint.ScrollToRow(ll_row)
dw_sprint.SetRow(ll_row)

end event

type dw_sprint from datawindow within w_sprint
integer y = 12
integer width = 3072
integer height = 800
integer taborder = 10
string title = "none"
string dataobject = "d_sprint"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

