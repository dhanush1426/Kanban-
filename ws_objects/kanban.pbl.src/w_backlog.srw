$PBExportHeader$w_backlog.srw
forward
global type w_backlog from window
end type
type pb_2 from picturebutton within w_backlog
end type
type pb_1 from picturebutton within w_backlog
end type
type cb_2 from commandbutton within w_backlog
end type
type st_3 from statictext within w_backlog
end type
type ddl_priority from dropdownlistbox within w_backlog
end type
type st_2 from statictext within w_backlog
end type
type st_1 from statictext within w_backlog
end type
type cb_1 from commandbutton within w_backlog
end type
type dw_1 from datawindow within w_backlog
end type
end forward

global type w_backlog from window
integer width = 7790
integer height = 2836
boolean titlebar = true
string title = "Backlog "
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
windowstate windowstate = maximized!
long backcolor = 16777215
string icon = "AppIcon!"
boolean center = true
pb_2 pb_2
pb_1 pb_1
cb_2 cb_2
st_3 st_3
ddl_priority ddl_priority
st_2 st_2
st_1 st_1
cb_1 cb_1
dw_1 dw_1
end type
global w_backlog w_backlog

type variables
long il_doubleclickedrow
end variables

forward prototypes
public function boolean of_validate_backlog (integer ai_row)
end prototypes

public function boolean of_validate_backlog (integer ai_row);string  ls_title
string  ls_priority
integer li_assignedto
integer li_statusid
integer li_sprintid
integer li_move

//inputs get
ls_title      = dw_1.GetItemString(ai_row, "title")
ls_priority   = dw_1.GetItemString(ai_row, "priority")
li_assignedto = dw_1.GetItemNumber(ai_row, "assigned_to")
li_statusid   = dw_1.GetItemNumber(ai_row, "status_id")
li_sprintid   = dw_1.GetItemNumber(ai_row, "sprint_id")
li_move       = dw_1.GetItemNumber(ai_row, "move")

//title illama backlog vandhu create aagathu
//IF IsNull(ls_title) OR Trim(ls_title) = "" THEN
//   MessageBox("Validation Error", &
//      "Row " + String(ai_row) + &
//      ": Title cannot be empty.")
//   RETURN FALSE
//END IF


IF IsNull(ls_priority) OR Trim(ls_priority) = "" THEN
   MessageBox("KanBan", "Priority is Required.")
   RETURN FALSE
END IF

//move pandrappo yarr name nu vennum athukkaga
IF IsNull(li_assignedto) OR li_assignedto <= 0 THEN
   MessageBox("KanBan", "~'Assigned To '~ Must Be Selected.")
   RETURN FALSE
END IF

// status kandippa backlog aa vachu move pannakudathu onnu --todo/progress//etc...
IF IsNull(li_statusid) OR li_statusid <= 1 THEN
   MessageBox("KanBan"," Status Must Not Be Backlog.")
   RETURN FALSE
END IF

// entha sprint la poguthu nu pakkanum only active sprints based on dates
IF IsNull(li_sprintid) OR li_sprintid <= 0 THEN
   MessageBox("KanBan"," Sprint Must Be Selected.")
   RETURN FALSE
END IF

RETURN TRUE
end function

on w_backlog.create
this.pb_2=create pb_2
this.pb_1=create pb_1
this.cb_2=create cb_2
this.st_3=create st_3
this.ddl_priority=create ddl_priority
this.st_2=create st_2
this.st_1=create st_1
this.cb_1=create cb_1
this.dw_1=create dw_1
this.Control[]={this.pb_2,&
this.pb_1,&
this.cb_2,&
this.st_3,&
this.ddl_priority,&
this.st_2,&
this.st_1,&
this.cb_1,&
this.dw_1}
end on

on w_backlog.destroy
destroy(this.pb_2)
destroy(this.pb_1)
destroy(this.cb_2)
destroy(this.st_3)
destroy(this.ddl_priority)
destroy(this.st_2)
destroy(this.st_1)
destroy(this.cb_1)
destroy(this.dw_1)
end on

event open;dw_1.settransobject(Sqlca)
dw_1.retrieve()
end event

type pb_2 from picturebutton within w_backlog
integer x = 5088
integer y = 276
integer width = 192
integer height = 140
integer taborder = 50
integer textsize = -14
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
string picturename = "C:\Users\dasappagarisreenivas\OneDrive - Optisol Business Solutions Private Limited\Documents\Kanban\Images\image new.jpg"
alignment htextalign = right!
long backcolor = 134217742
end type

event dragdrop;//DataWindow ldw_Source
//Integer li_Choice

//IF source.TypeOf() = DataWindow! THEN

//   ldw_Source = source
//  // ll_RowToDelete = Long(ldw_Source.Tag)

//   IF il_doubleclickedrow > 0 THEN
//      li_Choice = MessageBox("Delete", &
//      "Are you sure you want to delete this backlog?", Question!, YesNo!, 2)

//      IF li_Choice = 1 THEN
//         ldw_Source.DeleteRow(il_doubleclickedrow)
//			ldw_Source.update()
//      END IF
//   END IF

//END IF

end event

event dragenter;DataWindow ldw_Source
Integer li_Choice

IF source.TypeOf() = DataWindow! THEN

   ldw_Source = source
  // ll_RowToDelete = Long(ldw_Source.Tag)

   IF il_doubleclickedrow > 0 THEN
      li_Choice = MessageBox("Delete", &
      "Are you sure you want to delete this backlog?", Question!, YesNo!, 2)

      IF li_Choice = 1 THEN
         ldw_Source.DeleteRow(il_doubleclickedrow)
			ldw_Source.update()
      END IF
   END IF

END IF

end event

type pb_1 from picturebutton within w_backlog
integer x = 4114
integer y = 280
integer width = 901
integer height = 140
integer taborder = 10
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
string text = "Create New Backlog"
boolean originalsize = true
vtextalign vtextalign = vcenter!
end type

event clicked;open(w_backlog_new)
end event

type cb_2 from commandbutton within w_backlog
integer x = 1280
integer y = 308
integer width = 178
integer height = 136
integer taborder = 60
integer textsize = -16
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Black"
string text = "↻"
end type

event clicked;
dw_1.SetFilter("")
dw_1.Filter()
dw_1.Retrieve()
ddl_priority.Text = ""
ddl_priority.SelectItem(0) 
end event

type st_3 from statictext within w_backlog
integer x = 215
integer y = 320
integer width = 357
integer height = 104
integer textsize = -14
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 553648127
string text = "Priority :"
boolean focusrectangle = false
end type

type ddl_priority from dropdownlistbox within w_backlog
integer x = 567
integer y = 312
integer width = 686
integer height = 420
integer taborder = 20
integer textsize = -14
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI"
long textcolor = 33554432
string item[] = {"High","Medium","Low"}
borderstyle borderstyle = stylelowered!
end type

event selectionchanged;string ls_filter
string ls_value

ls_value = ddl_priority.Text

// -------------------------------
// Apply filter based on selection
// -------------------------------
CHOOSE CASE ls_value
   CASE "High"
      ls_filter = "priority = 'High'"

   CASE "Medium"
      ls_filter = "priority = 'Medium'"

   CASE "Low"
      ls_filter = "priority = 'Low'"

   CASE ELSE
      // All or empty selection
      ls_filter = ""
END CHOOSE

// -------------------------------
// Apply DataWindow filter
// -------------------------------
dw_1.SetFilter(ls_filter)
dw_1.Filter()

end event

type st_2 from statictext within w_backlog
boolean visible = false
integer x = 1769
integer y = 116
integer width = 1015
integer height = 112
integer textsize = -11
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Black"
long textcolor = 33554432
long backcolor = 553648127
string text = "Pending / Unprocessed items"
boolean focusrectangle = false
end type

type st_1 from statictext within w_backlog
integer x = 197
integer y = 60
integer width = 923
integer height = 160
integer textsize = -22
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 553648127
string text = "Backlog Tasks"
boolean focusrectangle = false
end type

type cb_1 from commandbutton within w_backlog
integer x = 3301
integer y = 276
integer width = 672
integer height = 140
integer taborder = 30
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
string text = "Move to task"
end type

event clicked;integer li_row
boolean lb_valid
long ll_selected_count = 0
boolean lb_any_warning = FALSE

dw_1.AcceptText()

FOR li_row = 1 TO dw_1.RowCount()


   IF dw_1.GetItemStatus(li_row,0, Primary!) = DataModified! AND &
      dw_1.GetItemNumber(li_row, "move") <> 1 THEN

      lb_any_warning = TRUE

      MessageBox("Warning", &
         "Row " + String(li_row) + &
         " has changes but is not selected")

   END IF

   IF dw_1.GetItemNumber(li_row, "move") = 1 THEN

      ll_selected_count++

      lb_valid = of_validate_backlog(li_row)
      IF NOT lb_valid THEN
         RETURN
		else
			dw_1.update()
			dw_1.retrieve()
      END IF

   END IF

NEXT


IF lb_any_warning = true THEN
   MessageBox("Info", &
      "Please select all modified rows before proceeding")
   RETURN
END IF

IF ll_selected_count = 0 THEN
   MessageBox("Info", "Please select at least one row")
   RETURN
END IF

MessageBox("KanBan", "Moved Successfully")

end event

type dw_1 from datawindow within w_backlog
integer x = 215
integer y = 516
integer width = 5490
integer height = 1436
integer taborder = 40
string dragicon = "C:\Users\dasappagarisreenivas\OneDrive - Optisol Business Solutions Private Limited\Documents\Kanban\Images\image (1).ico"
string title = "none"
string dataobject = "d_kanban_backlog"
boolean hscrollbar = true
boolean vscrollbar = true
end type

event itemchanged;boolean lb_return
if dwo.name = "move" then
	if dec(data) = 1 then
		lb_return = of_validate_backlog(row)
		if lb_return = false then return 1
		end if
End if

end event

event itemerror;return 1
end event

event doubleclicked;IF row > 0 THEN
	dw_1.SelectRow(0, FALSE)   // Clear previous selections
   dw_1.SelectRow(row, TRUE)  // Select only this row
   il_doubleclickedrow = row
	dw_1.dragauto= true
END IF
end event

