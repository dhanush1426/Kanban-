$PBExportHeader$w_kanban.srw
forward
global type w_kanban from window
end type
type shl_1 from statichyperlink within w_kanban
end type
type dw_sprint_nav from datawindow within w_kanban
end type
type pb_next from picturebutton within w_kanban
end type
type pb_prev from picturebutton within w_kanban
end type
type sle_sprint_name from statictext within w_kanban
end type
type dw_done from datawindow within w_kanban
end type
type dw_review from datawindow within w_kanban
end type
type st_1 from statictext within w_kanban
end type
type dw_progress from datawindow within w_kanban
end type
type dw_todo from datawindow within w_kanban
end type
type ln_1 from line within w_kanban
end type
type ln_2 from line within w_kanban
end type
type ln_3 from line within w_kanban
end type
type restclient_1 from restclient within w_kanban
end type
end forward

global type w_kanban from window
integer width = 6432
integer height = 2612
boolean titlebar = true
string title = "Kanban Board"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
windowstate windowstate = maximized!
long backcolor = 16777215
string icon = "DataWindow5!"
boolean center = true
shl_1 shl_1
dw_sprint_nav dw_sprint_nav
pb_next pb_next
pb_prev pb_prev
sle_sprint_name sle_sprint_name
dw_done dw_done
dw_review dw_review
st_1 st_1
dw_progress dw_progress
dw_todo dw_todo
ln_1 ln_1
ln_2 ln_2
ln_3 ln_3
restclient_1 restclient_1
end type
global w_kanban w_kanban

type variables
datastore ids_sprint


boolean ib_drag, ib_mouse_down
long il_dragged_row, il_mouse_down_y, il_mouse_down_x
string is_data

DataWindow idw_drag_source
long       il_drag_row
boolean    ib_drag_active

//long gl_current_sprint_id
long gl_current_sprint_row
long gl_total_sprints

end variables

forward prototypes
public subroutine wf_load_board (integer al_sprint_id)
public function integer wf_send_task_status_mail (long al_task_id, long al_from_status, long al_to_status)
public subroutine uf_clear_all_selections ()
end prototypes

public subroutine wf_load_board (integer al_sprint_id);// Validate sprint
IF al_sprint_id <= 0 THEN RETURN

// avoid flicker
dw_todo.SetRedraw(FALSE)
dw_progress.SetRedraw(FALSE)
dw_review.SetRedraw(FALSE)
dw_done.SetRedraw(FALSE)

// Retrieve data for each Kanban column
dw_todo.Retrieve(al_sprint_id, 2)        // To Do
dw_progress.Retrieve(al_sprint_id, 3)    // In Progress
dw_review.Retrieve(al_sprint_id, 4)      // Review
dw_done.Retrieve(al_sprint_id, 5)        // Done

// Restore redraw
dw_todo.SetRedraw(TRUE)
dw_progress.SetRedraw(TRUE)
dw_review.SetRedraw(TRUE)
dw_done.SetRedraw(TRUE)

end subroutine

public function integer wf_send_task_status_mail (long al_task_id, long al_from_status, long al_to_status);long    ll_user_id
string  ls_email
string  ls_title
string  ls_status
string  ls_body
string ls_from_status
string ls_to_status


nvo_kanban_mail lnv_mail

// Get task info
SELECT assigned_to,
       title
INTO   :ll_user_id,
       :ls_title
FROM   kanban_task
WHERE  task_id = :al_task_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 OR ll_user_id <= 0 THEN
   RETURN -1
END IF

// Get user email
SELECT email
INTO   :ls_email
FROM   kanban_user
WHERE  user_id = :ll_user_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 OR IsNull(ls_email) OR ls_email = "" THEN
   RETURN -2
END IF

// Status text
CHOOSE CASE al_from_status
   CASE 1 ; ls_from_status = "Backlog"
   CASE 2 ; ls_from_status = "To Do"
   CASE 3 ; ls_from_status = "In Progress"
   CASE 4 ; ls_from_status = "Review / QA"
   CASE 5 ; ls_from_status = "Completed"
   CASE ELSE ; ls_from_status = "Unknown"
END CHOOSE

CHOOSE CASE al_to_status
   CASE 1 ; ls_to_status = "Backlog"
   CASE 2 ; ls_to_status = "To Do"
   CASE 3 ; ls_to_status = "In Progress"
   CASE 4 ; ls_to_status = "Review / QA"
   CASE 5 ; ls_to_status = "Completed"
   CASE ELSE ; ls_to_status = "Updated"
END CHOOSE


// Body
ls_body = &
   "Hello," + "~r~n~r~n" + &
   "Your task has been moved from '" + ls_from_status + "' to '" + ls_to_status + "'." + "~r~n~r~n" + &
   "Task ID : " + String(al_task_id) + "~r~n" + &
   "Title   : " + ls_title + "~r~n~r~n" + &
   "Regards," + "~r~n" + &
   "POWER BUILDER TEAM"


// Send mail
lnv_mail = CREATE nvo_kanban_mail

IF lnv_mail.sendmail( &
   ls_email, &
   "Task moved: " + ls_from_status + " → " + ls_to_status, &
   ls_body ) THEN
   DESTROY lnv_mail
   RETURN 1
ELSE
   DESTROY lnv_mail
   RETURN -3
END IF

end function

public subroutine uf_clear_all_selections ();// Clear selections in all Kanban DataWindows
 
IF IsValid(dw_todo) THEN
   dw_todo.SelectRow(0, FALSE)
END IF
 
IF IsValid(dw_progress) THEN
   dw_progress.SelectRow(0, FALSE)
END IF
 
IF IsValid(dw_review) THEN
   dw_review.SelectRow(0, FALSE)
END IF
 
IF IsValid(dw_done) THEN
   dw_done.SelectRow(0, FALSE)
END IF
end subroutine

on w_kanban.create
this.shl_1=create shl_1
this.dw_sprint_nav=create dw_sprint_nav
this.pb_next=create pb_next
this.pb_prev=create pb_prev
this.sle_sprint_name=create sle_sprint_name
this.dw_done=create dw_done
this.dw_review=create dw_review
this.st_1=create st_1
this.dw_progress=create dw_progress
this.dw_todo=create dw_todo
this.ln_1=create ln_1
this.ln_2=create ln_2
this.ln_3=create ln_3
this.restclient_1=create restclient_1
this.Control[]={this.shl_1,&
this.dw_sprint_nav,&
this.pb_next,&
this.pb_prev,&
this.sle_sprint_name,&
this.dw_done,&
this.dw_review,&
this.st_1,&
this.dw_progress,&
this.dw_todo,&
this.ln_1,&
this.ln_2,&
this.ln_3}
end on

on w_kanban.destroy
destroy(this.shl_1)
destroy(this.dw_sprint_nav)
destroy(this.pb_next)
destroy(this.pb_prev)
destroy(this.sle_sprint_name)
destroy(this.dw_done)
destroy(this.dw_review)
destroy(this.st_1)
destroy(this.dw_progress)
destroy(this.dw_todo)
destroy(this.ln_1)
destroy(this.ln_2)
destroy(this.ln_3)
destroy(this.restclient_1)
end on

event open;dw_sprint_nav.SetTransObject(SQLCA)
dw_sprint_nav.Retrieve()
dw_todo.Settransobject(sqlca)
dw_progress.Settransobject(sqlca)
dw_review.Settransobject(sqlca)
dw_done.Settransobject(sqlca)
//dw_todo.retrieve()
gl_total_sprints = dw_sprint_nav.rowcount()
long ll_row

// Find row where is_active = 1
ll_row = dw_sprint_nav.Find("is_active = 1", 1, dw_sprint_nav.RowCount())

// Safety fallback
IF ll_row <= 0 THEN
   ll_row = 1   // fallback to first sprint
END IF

// Store navigation state
gl_current_sprint_row = ll_row
gl_current_sprint_id  = dw_sprint_nav.GetItemNumber(ll_row, "sprint_id")

// Display sprint name
sle_sprint_name.Text = dw_sprint_nav.GetItemString(ll_row, "sprint_name")

// Load Kanban board
wf_load_board(gl_current_sprint_id)
dw_todo.retrieve(gl_current_sprint_id)

//gl_current_sprint =2


end event

type shl_1 from statichyperlink within w_kanban
string tag = "Add Task"
integer x = 1294
integer y = 136
integer width = 114
integer height = 104
integer textsize = -16
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string pointer = "HyperLink!"
long textcolor = 33554432
long backcolor = 553648127
string text = "+"
borderstyle borderstyle = styleraised!
boolean focusrectangle = false
end type

event clicked;//long   ll_task_id
//string ls_parm
 
//SELECT ISNULL(MAX(task_id), 0) + 1
//INTO :ll_task_id
//FROM kanban_task
//USING SQLCA;
 
//IF SQLCA.SQLCode <> 0 THEN
//   MessageBox("Error", "Unable to generate Task ID")
//   RETURN
//END IF
 
//ls_parm = String(ll_task_id) + "|" + String(gl_current_sprint_id)
//ib_is_new=true
//OpenWithParm(w_task_view, ll_task_id)

// new code

long    ll_sprint_id
long    ll_task_id
long    li_is_active
date    ld_today, ld_start_date, ld_end_date
string  ls_parm

// Use global sprint ID
ll_sprint_id = gl_current_sprint_id
ld_today     = Today()

// Get sprint details
SELECT start_date, end_date, is_active
INTO :ld_start_date, :ld_end_date, :li_is_active
FROM kanban_sprint
WHERE sprint_id = :ll_sprint_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   MessageBox("DB Error", SQLCA.SQLErrText)
   RETURN
END IF

// Validation checks
IF li_is_active = 0 THEN
   MessageBox("Validation", &
   "This sprint is inactive. You cannot save tasks in an inactive sprint.")
   RETURN
END IF

IF ld_today < ld_start_date THEN
   MessageBox("Validation", &
   "This sprint has not started yet. Start Date: " + String(ld_start_date))
   RETURN
END IF

IF ld_today > ld_end_date THEN
   MessageBox("Validation", &
   "This sprint ended on " + String(ld_end_date) + &
   ". You cannot save tasks in a closed sprint.")
   RETURN
END IF

// Generate new Task ID
SELECT ISNULL(MAX(task_id), 0) + 1
INTO :ll_task_id
FROM kanban_task
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   MessageBox("Error", "Unable to generate Task ID")
   RETURN
END IF

// Prepare parameter
ls_parm = String(ll_task_id) + "|" + String(ll_sprint_id)

ib_is_new = TRUE

// Open task window
OpenWithParm(w_task_view, ll_task_id)
end event

type dw_sprint_nav from datawindow within w_kanban
boolean visible = false
integer x = 5125
integer width = 686
integer height = 400
integer taborder = 20
string title = "none"
string dataobject = "d_sprint_nav"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

type pb_next from picturebutton within w_kanban
integer x = 1723
integer y = 28
integer width = 110
integer height = 96
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string picturename = "Next!"
alignment htextalign = left!
end type

event clicked;IF gl_current_sprint_row >= gl_total_sprints THEN RETURN

gl_current_sprint_row = gl_current_sprint_row +1

gl_current_sprint_id = dw_sprint_nav.GetItemNumber(gl_current_sprint_row, "sprint_id")
sle_sprint_name.Text = dw_sprint_nav.GetItemString(gl_current_sprint_row, "sprint_name")

wf_load_board(gl_current_sprint_id)

end event

type pb_prev from picturebutton within w_kanban
integer x = 361
integer y = 28
integer width = 110
integer height = 96
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
boolean originalsize = true
string picturename = "Prior!"
alignment htextalign = left!
end type

event clicked;IF gl_current_sprint_row <= 1 THEN RETURN

gl_current_sprint_row = gl_current_sprint_row - 1

gl_current_sprint_id = dw_sprint_nav.GetItemNumber(gl_current_sprint_row, "sprint_id")
sle_sprint_name.Text = dw_sprint_nav.GetItemString(gl_current_sprint_row, "sprint_name")

wf_load_board(gl_current_sprint_id)

end event

type sle_sprint_name from statictext within w_kanban
integer x = 503
integer y = 32
integer width = 1193
integer height = 88
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 134217741
long backcolor = 67108864
string text = "Sprint 1"
alignment alignment = center!
boolean border = true
boolean focusrectangle = false
end type

type dw_done from datawindow within w_kanban
event ue_mouse_move pbm_mousemove
event ue_lbuttonup pbm_dwnlbuttonup
integer x = 4841
integer y = 144
integer width = 1326
integer height = 2344
integer taborder = 20
string dragicon = "MenuIcon!"
string title = "none"
string dataobject = "d_kanban_task_completed"
boolean border = false
boolean livescroll = true
borderstyle borderstyle = styleraised!
end type

event ue_mouse_move;IF ib_drag THEN
	IF ib_mouse_down THEN
		IF (Abs(PointerX() - il_mouse_down_x) > 50) OR (Abs(PointerY() - il_mouse_down_y) > 50) OR (PointerX() = 0) OR (PointerY() = 0) THEN
			Drag(Begin!)
		END IF
	END IF
END IF
end event

event ue_lbuttonup;long l_i
ib_Mouse_Down = False
IF ib_drag THEN
	ib_drag = False
	This.Drag(End!)
END IF


end event

event clicked;// If user clicked empty space, clear selection and exit
IF row <= 0 THEN
   Parent.uf_clear_all_selections()
   ib_mouse_down = FALSE
   RETURN
END IF
 
// Clear selection in all DWs
Parent.uf_clear_all_selections()
 
// Select only the clicked row
this.SelectRow(row, TRUE)

this.selectrow(0, FALSE) 
this.selectrow(row, TRUE) 
ib_drag = (row > 0)
il_dragged_row = row
IF ib_drag THEN
	ib_mouse_down = TRUE
	il_mouse_down_x = xpos
	il_mouse_down_y = ypos
ELSE
	ib_mouse_down = FALSE
END IF
end event

event dragdrop;//DataWindow ldw_Source
 
//IF source.TypeOf() = DataWindow! THEN
//      ldw_Source = source
//      IF row > 0 THEN
//         ldw_Source.RowsMove(row, row, Primary!, &
//            This, 1, Primary!)
//      END IF
//END IF
long ll_task_id
long ll_to_status
string ls_control_name

ls_control_name = this.ClassName()  
 
// Validate drag state
IF NOT ib_drag_active THEN RETURN
IF idw_drag_source = this THEN RETURN
IF il_drag_row <= 0 THEN RETURN
 
// Get task_id from source DW
ll_task_id = idw_drag_source.GetItemNumber(il_drag_row, "task_id")

// Determine target status by DW name
CHOOSE CASE ls_control_name
   CASE "dw_backlog"   
		ll_to_status = 1
   CASE "dw_todo"      
		ll_to_status = 2
   CASE "dw_progress"  
		ll_to_status = 3
   CASE "dw_review"    
		ll_to_status = 4
   CASE "dw_done"      
		ll_to_status = 5
   CASE ELSE
      RETURN
END CHOOSE
 
UPDATE kanban_task
SET status_id  = :ll_to_status,
    updated_on = GETDATE()
WHERE task_id = :ll_task_id
USING SQLCA;
 
IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", "Failed to move task")
	GOTO cleanup
END IF
 
COMMIT USING SQLCA;
 
//wf_send_task_status_mail(ll_task_id, ll_to_status)
wf_load_board(gl_current_sprint_id)

cleanup:
ib_drag_active  = FALSE
//idw_drag_source ="'"
il_drag_row     = 0

 

end event

event dragenter;// Highlight target DW
this.SetRedraw(FALSE)
this.Modify("DataWindow.Color='230 240 255'")
this.SetRedraw(TRUE)

end event

event dragwithin;IF this.GetRow() <= 0 THEN RETURN

// Capture drag source once
IF NOT ib_drag_active THEN
   idw_drag_source = this
   il_drag_row     = this.GetRow()
   ib_drag_active  = TRUE
END IF

end event

event rbuttondown;//// Example in a user-defined event mapped to pbm_dwnmousemove
//IF event move() THEN
//    this.Drag(Begin!)
//END IF

end event

event rowfocuschanged;long ll_task_id
string ls_dragdata

IF this.GetRow() <= 0 THEN RETURN

ll_task_id = this.GetItemNumber(this.GetRow(), "task_id")

// Encode task_id|from_status
ls_dragdata = String(ll_task_id) + "|2"

// Start drag
//Drag(ls_dragdata)

end event

event doubleclicked;long ll_task_id
IF row <= 0 THEN
    RETURN
END IF
ll_task_id = This.GetItemNumber(row, "task_id")

IF IsNull(ll_task_id) OR ll_task_id <= 0 THEN
    RETURN
END IF
ib_is_new = false
OpenWithParm(w_task_view, ll_task_id)


end event

type dw_review from datawindow within w_kanban
event ue_mouse_move pbm_mousemove
event ue_lbuttonup pbm_dwnlbuttonup
integer x = 3255
integer y = 144
integer width = 1326
integer height = 2344
integer taborder = 20
string dragicon = "MenuIcon!"
string title = "none"
string dataobject = "d_kanban_task_review"
boolean border = false
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event ue_mouse_move;IF ib_drag THEN
	IF ib_mouse_down THEN
		IF (Abs(PointerX() - il_mouse_down_x) > 50) OR (Abs(PointerY() - il_mouse_down_y) > 50) OR (PointerX() = 0) OR (PointerY() = 0) THEN
			Drag(Begin!)
		END IF
	END IF
END IF
end event

event ue_lbuttonup;long l_i
ib_Mouse_Down = False
IF ib_drag THEN
	ib_drag = False
	This.Drag(End!)
END IF


end event

event clicked;// If user clicked empty space, clear selection and exit
IF row <= 0 THEN
   Parent.uf_clear_all_selections()
   ib_mouse_down = FALSE
   RETURN
END IF
 
// Clear selection in all DWs
Parent.uf_clear_all_selections()
 
// Select only the clicked row
this.SelectRow(row, TRUE)

this.selectrow(0, FALSE) 
this.selectrow(row, TRUE) 
ib_drag = (row > 0)
il_dragged_row = row
IF ib_drag THEN
	ib_mouse_down = TRUE
	il_mouse_down_x = xpos
	il_mouse_down_y = ypos
ELSE
	ib_mouse_down = FALSE
END IF
end event

event dragdrop;//DataWindow ldw_Source
 
//IF source.TypeOf() = DataWindow! THEN
//      ldw_Source = source
//      IF row > 0 THEN
//         ldw_Source.RowsMove(row, row, Primary!, &
//            This, 1, Primary!)
//      END IF
//END IF
long ll_task_id
long ll_to_status
string ls_control_name

ls_control_name = this.ClassName() 

// Validate drag state
IF NOT ib_drag_active THEN RETURN
IF idw_drag_source = this THEN RETURN
IF il_drag_row <= 0 THEN RETURN

// Get task_id from source DW
ll_task_id = idw_drag_source.GetItemNumber(il_drag_row, "task_id")

// Determine target status by DW name
CHOOSE CASE ls_control_name
   CASE "dw_backlog"   
		ll_to_status = 1
   CASE "dw_todo"      
		ll_to_status = 2
   CASE "dw_progress"  
		ll_to_status = 3
   CASE "dw_review"    
		ll_to_status = 4
   CASE "dw_done"      
		ll_to_status = 5
   CASE ELSE
      RETURN
END CHOOSE


UPDATE kanban_task
SET status_id  = :ll_to_status,
    updated_on = GETDATE()
WHERE task_id = :ll_task_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", "Failed to move task")
	GOTO cleanup
END IF

COMMIT USING SQLCA;

//wf_send_task_status_mail(ll_task_id, ll_to_status)

wf_load_board(gl_current_sprint_id)
cleanup:
ib_drag_active  = FALSE
//idw_drag_source ="'"
il_drag_row     = 0

end event

event dragenter;// Highlight target DW
this.SetRedraw(FALSE)
this.Modify("DataWindow.Color='230 240 255'")
this.SetRedraw(TRUE)

end event

event dragwithin;IF this.GetRow() <= 0 THEN RETURN

// Capture drag source once
IF NOT ib_drag_active THEN
   idw_drag_source = this
   il_drag_row     = this.GetRow()
   ib_drag_active  = TRUE
END IF

end event

event rbuttondown;//// Example in a user-defined event mapped to pbm_dwnmousemove
//IF event move() THEN
//    this.Drag(Begin!)
//END IF

end event

event rowfocuschanged;long ll_task_id
string ls_dragdata

IF this.GetRow() <= 0 THEN RETURN

ll_task_id = this.GetItemNumber(this.GetRow(), "task_id")

// Encode task_id|from_status
ls_dragdata = String(ll_task_id) + "|2"

// Start drag
//Drag(ls_dragdata)

end event

event doubleclicked;long ll_task_id
IF row <= 0 THEN
    RETURN
END IF
ll_task_id = This.GetItemNumber(row, "task_id")

IF IsNull(ll_task_id) OR ll_task_id <= 0 THEN
    RETURN
END IF
ib_is_new = false
OpenWithParm(w_task_view, ll_task_id)

end event

type st_1 from statictext within w_kanban
integer x = 46
integer y = 36
integer width = 283
integer height = 84
integer textsize = -11
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 553648127
string text = "Sprint :"
alignment alignment = center!
boolean focusrectangle = false
end type

type dw_progress from datawindow within w_kanban
event ue_mouse_move pbm_mousemove
event ue_lbuttonup pbm_dwnlbuttonup
integer x = 1659
integer y = 144
integer width = 1326
integer height = 2344
integer taborder = 10
string dragicon = "MenuIcon!"
string title = "none"
string dataobject = "d_kanban_task_inprogress"
boolean border = false
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event ue_mouse_move;IF ib_drag THEN
	IF ib_mouse_down THEN
		IF (Abs(PointerX() - il_mouse_down_x) > 50) OR (Abs(PointerY() - il_mouse_down_y) > 50) OR (PointerX() = 0) OR (PointerY() = 0) THEN
			Drag(Begin!)
		END IF
	END IF
END IF
end event

event ue_lbuttonup;long l_i
ib_Mouse_Down = False
IF ib_drag THEN
	ib_drag = False
	This.Drag(End!)
END IF


end event

event clicked;// If user clicked empty space, clear selection and exit
IF row <= 0 THEN
   Parent.uf_clear_all_selections()
   ib_mouse_down = FALSE
   RETURN
END IF
 
// Clear selection in all DWs
Parent.uf_clear_all_selections()
 
// Select only the clicked row
this.SelectRow(row, TRUE)

this.selectrow(0, FALSE) 
this.selectrow(row, TRUE) 
ib_drag = (row > 0)
il_dragged_row = row
IF ib_drag THEN
	ib_mouse_down = TRUE
	il_mouse_down_x = xpos
	il_mouse_down_y = ypos
ELSE
	ib_mouse_down = FALSE
END IF
end event

event dragdrop;//DataWindow ldw_Source
 
//IF source.TypeOf() = DataWindow! THEN
//      ldw_Source = source
//      IF row > 0 THEN
//         ldw_Source.RowsMove(row, row, Primary!, &
//            This, 1, Primary!)
//      END IF
//END IF
long ll_task_id
long ll_to_status
long ll_from_status
string ls_control_name

ls_control_name = this.ClassName() 

// Validate drag state
IF NOT ib_drag_active THEN RETURN
IF idw_drag_source = this THEN RETURN
IF il_drag_row <= 0 THEN RETURN

// Get task_id from source DW
ll_task_id = idw_drag_source.GetItemNumber(il_drag_row, "task_id")
SELECT status_id
INTO :ll_from_status
FROM kanban_task
WHERE task_id = :ll_task_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   RETURN
END IF


// Determine target status by DW name
CHOOSE CASE ls_control_name
   CASE "dw_backlog"   
		ll_to_status = 1
   CASE "dw_todo"      
		ll_to_status = 2
   CASE "dw_progress"  
		ll_to_status = 3
   CASE "dw_review"    
		ll_to_status = 4
   CASE "dw_done"      
		ll_to_status = 5
   CASE ELSE
      RETURN
END CHOOSE


UPDATE kanban_task
SET status_id  = :ll_to_status,
    updated_on = GETDATE()
WHERE task_id = :ll_task_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", "Failed to move task")
	GOTO cleanup
END IF

COMMIT USING SQLCA;
//wf_send_task_status_mail(ll_task_id, ll_to_status)
//wf_send_task_status_mail(ll_task_id, ll_from_status, ll_to_status)

wf_load_board(gl_current_sprint_id)
cleanup:
ib_drag_active  = FALSE
//idw_drag_source ="'"
il_drag_row     = 0

end event

event dragenter;// Highlight target DW
this.SetRedraw(FALSE)
this.Modify("DataWindow.Color='230 240 255'")
this.SetRedraw(TRUE)

end event

event dragwithin;IF this.GetRow() <= 0 THEN RETURN

// Capture drag source once
IF NOT ib_drag_active THEN
   idw_drag_source = this
   il_drag_row     = this.GetRow()
   ib_drag_active  = TRUE
END IF

end event

event rbuttondown;//// Example in a user-defined event mapped to pbm_dwnmousemove
//IF event move() THEN
//    this.Drag(Begin!)
//END IF

end event

event rowfocuschanged;long ll_task_id
string ls_dragdata

IF this.GetRow() <= 0 THEN RETURN

ll_task_id = this.GetItemNumber(this.GetRow(), "task_id")

// Encode task_id|from_status
ls_dragdata = String(ll_task_id) + "|2"

// Start drag
//Drag(ls_dragdata)

end event

event doubleclicked;long ll_task_id
IF row <= 0 THEN
    RETURN
END IF
ll_task_id = This.GetItemNumber(row, "task_id")

IF IsNull(ll_task_id) OR ll_task_id <= 0 THEN
    RETURN
END IF
ib_is_new = false
OpenWithParm(w_task_view, ll_task_id)

end event

type dw_todo from datawindow within w_kanban
event ue_mouse_move pbm_mousemove
event ue_lbuttonup pbm_dwnlbuttonup
integer x = 101
integer y = 144
integer width = 1326
integer height = 2344
integer taborder = 10
string dragicon = "MenuIcon!"
string title = "none"
string dataobject = "d_kanban_task"
boolean border = false
boolean livescroll = true
end type

event ue_mouse_move;IF ib_drag THEN
	IF ib_mouse_down THEN
		IF (Abs(PointerX() - il_mouse_down_x) > 50) OR (Abs(PointerY() - il_mouse_down_y) > 50) OR (PointerX() = 0) OR (PointerY() = 0) THEN
			Drag(Begin!)
		END IF
	END IF
END IF
end event

event ue_lbuttonup;long l_i
ib_Mouse_Down = False
IF ib_drag THEN
	ib_drag = False
	This.Drag(End!)
END IF


end event

event rbuttondown;//// Example in a user-defined event mapped to pbm_dwnmousemove
//IF event move() THEN
//    this.Drag(Begin!)
//END IF

end event

event clicked;// If user clicked empty space, clear selection and exit
IF row <= 0 THEN
   Parent.uf_clear_all_selections()
   ib_mouse_down = FALSE
   RETURN
END IF
 
// Clear selection in all DWs
Parent.uf_clear_all_selections()
 
// Select only the clicked row
this.SelectRow(row, TRUE)

this.selectrow(0, FALSE) 
this.selectrow(row, TRUE) 
ib_drag = (row > 0)
il_dragged_row = row
IF ib_drag THEN
	ib_mouse_down = TRUE
	il_mouse_down_x = xpos
	il_mouse_down_y = ypos
ELSE
	ib_mouse_down = FALSE
END IF
end event

event rowfocuschanged;long ll_task_id
string ls_dragdata

IF this.GetRow() <= 0 THEN RETURN

ll_task_id = this.GetItemNumber(this.GetRow(), "task_id")

// Encode task_id|from_status
ls_dragdata = String(ll_task_id) + "|2"

// Start drag
//Drag(ls_dragdata)

end event

event dragdrop;//DataWindow ldw_Source
 
//IF source.TypeOf() = DataWindow! THEN
//      ldw_Source = source
//      IF row > 0 THEN
//         ldw_Source.RowsMove(row, row, Primary!, &
//            This, 1, Primary!)
//      END IF
//END IF
long ll_task_id
long ll_to_status
string ls_control_name

ls_control_name = this.ClassName() 

// Validate drag state
IF NOT ib_drag_active THEN RETURN
IF idw_drag_source = this THEN RETURN
IF il_drag_row <= 0 THEN RETURN

// Get task_id from source DW
ll_task_id = idw_drag_source.GetItemNumber(il_drag_row, "task_id")

// Determine target status by DW name
CHOOSE CASE ls_control_name
   CASE "dw_backlog"   
		ll_to_status = 1
   CASE "dw_todo"      
		ll_to_status = 2
   CASE "dw_progress"  
		ll_to_status = 3
   CASE "dw_review"    
		ll_to_status = 4
   CASE "dw_done"      
		ll_to_status = 5
   CASE ELSE
      RETURN
END CHOOSE


UPDATE kanban_task
SET status_id  = :ll_to_status,
    updated_on = GETDATE()
WHERE task_id = :ll_task_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", "Failed to move task")
	GOTO cleanup
END IF

COMMIT USING SQLCA;
// Send mail on status change
//wf_send_task_status_mail(ll_task_id, ll_to_status)


wf_load_board(gl_current_sprint_id)
cleanup:
ib_drag_active  = FALSE
//idw_drag_source ="'"
il_drag_row     = 0

end event

event dragwithin;IF this.GetRow() <= 0 THEN RETURN

// Capture drag source once
IF NOT ib_drag_active THEN
   idw_drag_source = this
   il_drag_row     = this.GetRow()
   ib_drag_active  = TRUE
END IF

end event

event dragenter;// Highlight target DW
this.SetRedraw(FALSE)
this.Modify("DataWindow.Color='230 240 255'")
this.SetRedraw(TRUE)

end event

event doubleclicked;long ll_task_id
IF row <= 0 THEN
    RETURN
END IF
ll_task_id = This.GetItemNumber(row, "task_id")

IF IsNull(ll_task_id) OR ll_task_id <= 0 THEN
    RETURN
END IF
ib_is_new = false
OpenWithParm(w_task_view, ll_task_id)

end event

type ln_1 from line within w_kanban
long linecolor = 134217744
integer linethickness = 4
integer beginx = 3104
integer beginy = 148
integer endx = 3104
integer endy = 2496
end type

type ln_2 from line within w_kanban
long linecolor = 134217744
integer linethickness = 4
integer beginx = 4699
integer beginy = 144
integer endx = 4699
integer endy = 2492
end type

type ln_3 from line within w_kanban
long linecolor = 134217744
integer linethickness = 4
integer beginx = 1531
integer beginy = 148
integer endx = 1531
integer endy = 2496
end type

type restclient_1 from restclient within w_kanban descriptor "pb_nvo" = "true" 
end type

on restclient_1.create
call super::create
TriggerEvent( this, "constructor" )
end on

on restclient_1.destroy
TriggerEvent( this, "destructor" )
call super::destroy
end on

