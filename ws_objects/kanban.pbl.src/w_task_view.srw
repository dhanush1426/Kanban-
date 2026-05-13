$PBExportHeader$w_task_view.srw
forward
global type w_task_view from window
end type
type st_2 from statictext within w_task_view
end type
type st_1 from statictext within w_task_view
end type
type dw_comment_history from datawindow within w_task_view
end type
type pb_2 from picturebutton within w_task_view
end type
type rr_1 from roundrectangle within w_task_view
end type
type pb_1 from picturebutton within w_task_view
end type
type dw_1 from datawindow within w_task_view
end type
type dw_task_content from datawindow within w_task_view
end type
type cb_delete from commandbutton within w_task_view
end type
type cb_save from commandbutton within w_task_view
end type
type dw_task_meta from datawindow within w_task_view
end type
type ole_1 from olecontrol within w_task_view
end type
type rr_2 from roundrectangle within w_task_view
end type
end forward

global type w_task_view from window
integer width = 6738
integer height = 3188
boolean titlebar = true
string title = "Task detail"
boolean controlmenu = true
windowtype windowtype = response!
windowstate windowstate = maximized!
long backcolor = 553648127
string icon = "AppIcon!"
boolean center = true
event ue_postclose ( )
st_2 st_2
st_1 st_1
dw_comment_history dw_comment_history
pb_2 pb_2
rr_1 rr_1
pb_1 pb_1
dw_1 dw_1
dw_task_content dw_task_content
cb_delete cb_delete
cb_save cb_save
dw_task_meta dw_task_meta
ole_1 ole_1
rr_2 rr_2
end type
global w_task_view w_task_view

type variables
//boolean ib_is_new
long    il_task_id

blob ib_attachment_data
string is_attachment_name
boolean ib_file_selected
long ll_task_id
end variables

event ue_postclose();
//w_kanban.dw_todo.retrieve(gl_current_sprint_id)
end event

on w_task_view.create
this.st_2=create st_2
this.st_1=create st_1
this.dw_comment_history=create dw_comment_history
this.pb_2=create pb_2
this.rr_1=create rr_1
this.pb_1=create pb_1
this.dw_1=create dw_1
this.dw_task_content=create dw_task_content
this.cb_delete=create cb_delete
this.cb_save=create cb_save
this.dw_task_meta=create dw_task_meta
this.ole_1=create ole_1
this.rr_2=create rr_2
this.Control[]={this.st_2,&
this.st_1,&
this.dw_comment_history,&
this.pb_2,&
this.rr_1,&
this.pb_1,&
this.dw_1,&
this.dw_task_content,&
this.cb_delete,&
this.cb_save,&
this.dw_task_meta,&
this.ole_1,&
this.rr_2}
end on

on w_task_view.destroy
destroy(this.st_2)
destroy(this.st_1)
destroy(this.dw_comment_history)
destroy(this.pb_2)
destroy(this.rr_1)
destroy(this.pb_1)
destroy(this.dw_1)
destroy(this.dw_task_content)
destroy(this.cb_delete)
destroy(this.cb_save)
destroy(this.dw_task_meta)
destroy(this.ole_1)
destroy(this.rr_2)
end on

event open;//new code
//long ll_task_id

long ll_row
dw_task_content.SetTransObject(SQLCA)
dw_task_meta.SetTransObject(SQLCA)
ll_task_id = Message.DoubleParm
dw_1.settransobject(Sqlca)
dw_1.retrieve(ll_task_id)
IF ib_is_new THEN
   // Content DW → INSERT
   dw_task_content.Reset()
   ll_row = dw_task_content.InsertRow(0)
   dw_task_content.SetItem(ll_row, "task_id", ll_task_id)
   dw_task_content.Scrolltorow(ll_row)
   // Meta DW → UPDATE ONLY
   dw_task_meta.Reset()
   ll_row = dw_task_meta.InsertRow(0)
   dw_task_meta.SetItem(ll_row, "task_id", ll_task_id)
   dw_task_meta.SetItem(ll_row, "priority", "Low")
   dw_task_meta.SetItem(ll_row, "status_id", 2)
   dw_task_meta.SetItem(ll_row, "created_on", Today())
   dw_task_meta.SetItem(ll_row, "updated_on", Today())
	dw_task_content.Scrolltorow(ll_row)
	
   //  THIS LINE IS NON-NEGOTIABLE
   dw_task_meta.SetItem(ll_row, 0, DataModified!)
   RETURN
else

	// Existing task
//ll_task_id = Message.DoubleParm
dw_task_content.Retrieve(ll_task_id)
dw_task_meta.Retrieve(ll_task_id)
dw_comment_history.SetTransObject(SQLCA)
dw_comment_history.Retrieve(ll_task_id)
END IF
 
 
 
end event

event close;triggerevent("ue_postclose")

end event

type st_2 from statictext within w_task_view
integer x = 279
integer y = 2508
integer width = 873
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 134217857
long backcolor = 16777215
string text = "upload a file size between 20kb*"
boolean focusrectangle = false
end type

type st_1 from statictext within w_task_view
integer x = 4329
integer y = 2164
integer width = 576
integer height = 72
integer textsize = -11
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 16777215
string text = "Recent Comments"
boolean focusrectangle = false
end type

type dw_comment_history from datawindow within w_task_view
integer x = 4325
integer y = 2256
integer width = 1582
integer height = 372
integer taborder = 30
string title = "none"
string dataobject = "dw_comment_history"
boolean vscrollbar = true
boolean livescroll = true
end type

event buttonclicked;//long    ll_comment_id
//integer li_ans
 
//IF dwo.Name = "b_1" THEN
//    IF row <= 0 THEN RETURN
//    // Store editing row
//    gn_edit_row = row
//    // Enable editing only for clicked row
//    This.Modify( &
//    "comment_text.Protect='1~tIf(GetRow() = " + String(row) + ", 0, 1)'")
//    // Move cursor to comment text
//    This.SetRow(row)
//    This.SetColumn("comment_text")
//    This.SetFocus()
//    RETURN  
//END IF
 
//IF dwo.Name = "b_2" THEN
//    IF row <= 0 THEN RETURN
//    // Get primary key
//    ll_comment_id = This.GetItemNumber(row, "comment_id")
//    IF IsNull(ll_comment_id) OR ll_comment_id = 0 THEN
//        MessageBox("Error", "Invalid comment selected.")
//        RETURN
//    END IF
//    // Confirmation dialog
//    li_ans = MessageBox("Confirm Delete", &
//              "Are you sure you want to delete this comment?", &
//              Question!, YesNo!, 2)
//    IF li_ans <> 1 THEN RETURN  // 1 = Yes, 2 = No
//    DELETE FROM task_comments
//    WHERE comment_id = :ll_comment_id
//    USING SQLCA;

//    IF SQLCA.SQLCode <> 0 THEN
//        ROLLBACK USING SQLCA;
//        MessageBox("Database Error", SQLCA.SQLErrText)
//        RETURN
//    END IF
//    COMMIT USING SQLCA;
//    // Remove from UI buffer
//    This.DeleteRow(row)
//    // Reset edit state if deleted row was being edited
//    IF gn_edit_row = row THEN
//        gn_edit_row = 0
//        This.Modify("comment_text.Protect=1")
//    END IF
//    MessageBox("Success", "Comment deleted successfully.")
//    RETURN
//END IF

 //new code
 
 long    ll_comment_id
integer li_ans
string  ls_row_user
 
// EDIT BUTTON (b_1) - ONLY OWN COMMENT

IF dwo.Name = "b_1" THEN
 
    IF row <= 0 THEN RETURN
 
    // Get username of the comment owner (from DW column)
    ls_row_user = This.GetItemString(row, "kanban_user_commented_by")
 
    IF IsNull(ls_row_user) THEN ls_row_user = ""
 
    //  Ownership validation

    IF Lower(Trim(ls_row_user)) <> Lower(Trim(gs_logged_user)) THEN
        MessageBox("Access Denied", &
        "You can only edit your own comments.")
        RETURN
    END IF
 
    // Store editing row

    gn_edit_row = row
 
    // Enable editing only for this row

    This.Modify( &
    "comment_text.Protect='1~tIf(GetRow() = " + String(row) + ", 0, 1)'")
    // Move cursor to comment text
    This.SetRow(row)
    This.SetColumn("comment_text")
    This.SetFocus()
 
    RETURN
 
END IF
 
// DELETE BUTTON (b_2) - ONLY OWN COMMENT

IF dwo.Name = "b_2" THEN
 
    IF row <= 0 THEN RETURN
 
    // Get username of comment owner

    ls_row_user = This.GetItemString(row, "kanban_user_commented_by")
 
    IF IsNull(ls_row_user) THEN ls_row_user = ""
 
    //  Ownership validation for delete

    IF Lower(Trim(ls_row_user)) <> Lower(Trim(gs_logged_user)) THEN
        MessageBox("Access Denied", &
        "You can only delete your own comments.")
        RETURN
    END IF
 
    // Get primary key

    ll_comment_id = This.GetItemNumber(row, "comment_id")
 
    IF IsNull(ll_comment_id) OR ll_comment_id = 0 THEN
        MessageBox("Error", "Invalid comment selected.")
        RETURN
    END IF
 
    // Confirmation dialog

    li_ans = MessageBox("Confirm Delete", &
              "Are you sure you want to delete this comment?", &
              Question!, YesNo!, 2)
    IF li_ans <> 1 THEN RETURN
    DELETE FROM task_comments
    WHERE comment_id = :ll_comment_id
    USING SQLCA;
	 
    IF SQLCA.SQLCode <> 0 THEN
        ROLLBACK USING SQLCA;
        MessageBox("Database Error", SQLCA.SQLErrText)
        RETURN
    END IF
 
    COMMIT USING SQLCA;
 
    // Remove from UI
    This.DeleteRow(row)
 
    // Reset edit state if needed

    IF gn_edit_row = row THEN
        gn_edit_row = 0
        This.Modify("comment_text.Protect=1")
    END IF
    MessageBox("Success", "Comment deleted successfully.")
    RETURN
END IF

 
end event

type pb_2 from picturebutton within w_task_view
integer x = 773
integer y = 2588
integer width = 526
integer height = 104
integer taborder = 40
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "delete"
boolean originalsize = true
end type

event clicked;long     ll_row

long     ll_attachment_id

integer  li_count

integer  li_ans
 
ll_row = dw_1.GetRow()
 
IF ll_row <= 0 THEN

   MessageBox("Info", "Please select a file to delete.")

   RETURN

END IF
 
ll_attachment_id = dw_1.GetItemNumber(ll_row, "attachment_id")
 
// --------------------------------------------------

// Check if within 30 minutes using DATABASE

// (Example for SQL Server)

// --------------------------------------------------
 
SELECT COUNT(*)

INTO :li_count

FROM task_attachments

WHERE attachment_id = :ll_attachment_id

AND DATEDIFF(MINUTE, uploaded_on, GETDATE()) <= 30

USING SQLCA;
 
// --------------------------------------------------

// If not within 30 minutes

// --------------------------------------------------

IF li_count = 0 THEN

   MessageBox("Restriction", &
	"You can delete the file only within 30 minutes of upload.")

   RETURN

END IF
 
// --------------------------------------------------

// Confirm Delete

// --------------------------------------------------

li_ans = MessageBox("Confirm Delete", &
"Are you sure you want to delete this file?", Question!, YesNo!)
 
IF li_ans <> 1 THEN RETURN
 
// --------------------------------------------------

// Delete File

// --------------------------------------------------

DELETE FROM task_attachments

WHERE attachment_id = :ll_attachment_id

USING SQLCA;
 
IF SQLCA.SQLCode = 0 THEN

   COMMIT USING SQLCA;

   dw_1.Retrieve(ll_task_id)

   MessageBox("Success", "File deleted successfully.")

ELSE

   ROLLBACK USING SQLCA;

   MessageBox("Error", SQLCA.SQLErrText)

END IF

 
end event

type rr_1 from roundrectangle within w_task_view
long linecolor = 33554432
integer linethickness = 4
long fillcolor = 1073741824
integer x = 55
integer y = 8
integer width = 3822
integer height = 2728
integer cornerheight = 40
integer cornerwidth = 46
end type

type pb_1 from picturebutton within w_task_view
integer x = 270
integer y = 2588
integer width = 485
integer height = 100
integer taborder = 30
integer textsize = -8
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
string text = "+ADD"
boolean originalsize = true
vtextalign vtextalign = vcenter!
end type

event clicked;
//String ls_path, ls_file, ls_filetype
//Long ll_ret, ll_row
//Long ll_filesize
//long ll_name
//Integer li_fnum, li_count, li_dotpos
//Datetime ldt_now

//// Get selected row
//ll_row = dw_task_content.GetRow()

//// Select file
//ll_ret = GetFileOpenName("Select File", ls_path, ls_file, "pdf (*.pdf)")
//ll_name=dw_task_meta.getitemnumber(ll_row,"assigned_to")
//IF ll_ret <> 1 OR ls_file = "" THEN RETURN

//// Get file size
//ll_filesize = FileLength(ls_file)

////IF ll_filesize > 20000 THEN
////   MessageBox("Validation", "File size should not exceed 20 KB.")
////   RETURN
////END IF

//// Get file type
//li_dotpos = LastPos(ls_file, ".")

//IF li_dotpos > 0 THEN
//   ls_filetype = Lower(Mid(ls_file, li_dotpos + 1))
//ELSE
//   ls_filetype = "unknown"
//END IF

//// Current datetime
//ldt_now = DateTime(Today(), Now())

//// Read file into blob
//li_fnum = FileOpen(ls_file, StreamMode!)
//FileReadEx(li_fnum, ib_attachment_data)
//FileClose(li_fnum)

//// Get task id
//ll_task_id = dw_task_content.GetItemNumber(ll_row, "task_id")
//dw_1.accepttext()
////dw_1.SetItem(ll_row, "uploaded_by", ll_name)
//// Turn off AutoCommit
//SQLCA.AutoCommit = FALSE

//// Insert record
//INSERT INTO task_attachments
//(
//   task_id,
//   file_name,
//   file_type,
//	uploaded_by,
//  uploaded_on
//)
//VALUES
//(
//   :ll_task_id,
//   :ls_file,
//   :ls_filetype,
//	:ll_name,
//   :ldt_now
//)
//USING SQLCA;

//// Get latest attachment id
//SELECT MAX(attachment_id)
//INTO :li_count
//FROM task_attachments
//WHERE task_id = :ll_task_id
//USING SQLCA;

//// Update blob
//UPDATEBLOB task_attachments
//SET file_data = :ib_attachment_data
//WHERE task_id = :ll_task_id
//AND attachment_id = :li_count
//USING SQLCA;

//IF SQLCA.SQLCode <> 0 THEN
//   ROLLBACK USING SQLCA;
//   SQLCA.AutoCommit = TRUE
//   MessageBox("Error", SQLCA.SQLErrText)
//   RETURN
//END IF

//COMMIT USING SQLCA;
//SQLCA.AutoCommit = TRUE

//MessageBox("Success", "Attachment saved successfully.")

//dw_1.Retrieve(ll_task_id)
////// ----------------------------
String ls_path, ls_file, ls_filetype
Long ll_ret, ll_row
Long ll_filesize
Long ll_name
Integer li_fnum, li_count, li_dotpos
Datetime ldt_now


ll_row = dw_task_content.GetRow()
IF ll_row <= 0 THEN
   MessageBox("Validation","Select a task first.")
   RETURN
END IF


ll_ret = GetFileOpenName("Select File", ls_path, ls_file, "pdf (*.pdf)")
IF ll_ret <> 1 OR ls_file = "" THEN RETURN


ole_1.InsertFile(ls_file)


ll_filesize = FileLength(ls_file)


li_dotpos = LastPos(ls_file, ".")

IF li_dotpos > 0 THEN
   ls_filetype = Lower(Mid(ls_file, li_dotpos + 1))
ELSE
   ls_filetype = "unknown"
END IF


ldt_now = DateTime(Today(), Now())


ll_name = dw_task_meta.GetItemNumber(ll_row, "assigned_to")

li_fnum = FileOpen(ls_file, StreamMode!, Read!)
IF li_fnum <= 0 THEN
   MessageBox("Error","Cannot open file.")
   RETURN
END IF

FileReadEx(li_fnum, ib_attachment_data)
FileClose(li_fnum)

ll_task_id = dw_task_content.GetItemNumber(ll_row, "task_id")
dw_1.AcceptText()


SQLCA.AutoCommit = FALSE

INSERT INTO task_attachments
(
   task_id,
   file_name,
   file_type,
   uploaded_by,
   uploaded_on
)
VALUES
(
   :ll_task_id,
   :ls_file,
   :ls_filetype,
   :ll_name,
   :ldt_now
)
USING SQLCA;

SELECT MAX(attachment_id)
INTO :li_count
FROM task_attachments
WHERE task_id = :ll_task_id
USING SQLCA;

// Update blob
UPDATEBLOB task_attachments
SET file_data = :ib_attachment_data
WHERE task_id = :ll_task_id
AND attachment_id = :li_count
USING SQLCA;


IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   SQLCA.AutoCommit = TRUE
   MessageBox("Error", SQLCA.SQLErrText)
   RETURN
END IF

COMMIT USING SQLCA;
SQLCA.AutoCommit = TRUE

MessageBox("Success", "Attachment saved successfully.")

dw_1.Retrieve(ll_task_id)
end event

type dw_1 from datawindow within w_task_view
integer x = 274
integer y = 2116
integer width = 3365
integer height = 376
integer taborder = 20
string title = "none"
string dataobject = "d_attachements_grid"
boolean vscrollbar = true
end type

event doubleclicked;//long ll_attachment_id
//integer li_file
//string ls_tempfile ,ls_dir
//ls_dir="c:\temp\"
//If row <= 0   then return 
//If this.isselected(row)= True then 
//	this.selectrow(row,False)
//Else 
	
//	this.selectrow(0,False )
//	this.selectrow(row,True )
//end if 

//If dwo.name ='file_name' then 
//	if not directoryexists(ls_dir) then
//		createdirectory(ls_dir)
//end if

//ls_tempfile = ls_dir + dw_1.getitemstring(row,'file_name')
//ll_attachment_id =dw_1.getitemnumber(row,'attachment_id')
//select file_data into :ib_attachment_data from task_attachments where attachment_id=:ll_attachment_id ;
//li_file = FileOpen(ls_tempfile, StreamMode!, Write!, LockWrite!, Replace!)
//If li_file > 0 THEN
//    FilewriteEx(li_file, ib_attachment_data)
//    FileClose(li_file)
//   run('cmd.exe /c start "" "' + ls_tempfile + '"')
//End if 
//End if
datastore lds_blob
blob lb_blob
long ll_attachment_id
integer li_file
string ls_tempfile

ll_attachment_id = dw_1.GetItemNumber(row, "attachment_id")

lds_blob = CREATE datastore
lds_blob.DataObject = "d_blob_fetch"
lds_blob.SetTransObject(SQLCA)

lds_blob.Retrieve(ll_attachment_id)

IF lds_blob.RowCount() = 1 THEN

   lb_blob = lds_blob.Object.file_data[1]

   MessageBox("Debug", "Blob Size = " + String(Len(lb_blob)))

   ls_tempfile = "C:\temp\" + String(ll_attachment_id) + ".pdf"

   li_file = FileOpen(ls_tempfile, StreamMode!, Write!, LockWrite!, Replace!)

   IF li_file > 0 THEN
      FileWriteEx(li_file, lb_blob)
      FileClose(li_file)
      Run('cmd.exe /c start "" "' + ls_tempfile + '"')
   END IF

ELSE
   MessageBox("Error", "Blob not found.")
END IF

DESTROY lds_blob
end event

type dw_task_content from datawindow within w_task_view
integer x = 69
integer y = 28
integer width = 3712
integer height = 2064
integer taborder = 20
string title = "none"
string dataobject = "d_task_1"
boolean vscrollbar = true
boolean border = false
boolean livescroll = true
end type

event clicked;long ll_task_id
ll_task_id=dw_task_content.getitemnumber(row,"task_id")
if dwo.name ="b_1" then
	openwithparm(w_attachment,ll_task_id)
end if 
end event

event retrieveend;dw_task_content.setitem(1,"notes","")
end event

event itemerror;messagebox('','')
end event

type cb_delete from commandbutton within w_task_view
integer x = 3474
integer y = 2796
integer width = 320
integer height = 112
integer taborder = 30
integer textsize = -12
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string pointer = "HyperLink!"
string text = "Delete"
end type

event clicked;
long    ll_row
long    ll_task_id
integer li_ans

// --------------------
// SAFETY
// --------------------
IF NOT IsValid(dw_task_meta) THEN
   Close(w_task_view)
   RETURN
END IF

ll_row = dw_task_meta.GetRow()

IF ll_row <= 0 THEN
   Close(w_task_view)
   RETURN
END IF

ll_task_id = dw_task_meta.GetItemNumber(ll_row, "task_id")

// --------------------
// CONFIRMATION
// --------------------
li_ans = MessageBox("Confirm", "Do you want to delete this task?", Question!, YesNo!)

IF li_ans = 2 THEN RETURN // No

// --------------------
// NEW TASK → DISCARD ONLY
// --------------------
IF IsNull(ll_task_id) OR ll_task_id = 0 THEN
   dw_task_content.ResetUpdate()
   dw_task_meta.ResetUpdate()
   Close(w_task_view)
   RETURN
END IF

// --------------------
// EXISTING TASK → DELETE
// --------------------
// Delete from META DW (primary owner of task_id)
dw_task_meta.DeleteRow(ll_row)

IF dw_task_meta.Update() <> 1 THEN
   MessageBox("Delete Failed", SQLCA.SQLErrText)
   ROLLBACK USING SQLCA;
   RETURN
END IF

COMMIT USING SQLCA;


w_kanban.wf_load_board(gl_current_sprint_id)

Close(w_task_view)

end event

type cb_save from commandbutton within w_task_view
integer x = 3099
integer y = 2800
integer width = 311
integer height = 112
integer taborder = 20
integer textsize = -12
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string pointer = "HyperLink!"
string text = "Save"
end type

event clicked;
// //NEW CODE
 
//integer li_ret, li_is_active
//long   ll_comment_id, ll_sprint_id, ll_user_id
//string ls_title, ls_description, ls_accept, ls_note, ls_edit_comment
//date   ld_start_date, ld_end_date, ld_today
 
////  ACCEPT TEXT 
//dw_task_content.AcceptText()
//dw_task_meta.AcceptText()
//dw_comment_history.AcceptText()
 
//ls_title       = dw_task_content.GetItemString(1, "title")
//ls_description = dw_task_content.GetItemString(1, "description")
//ls_accept      = dw_task_content.GetItemString(1, "acceptance_criteria")
//ls_note        = dw_task_content.GetItemString(1, "notes")   // COMMENT FIELD
 
//// Null safety

//IF IsNull(ls_title) THEN ls_title = ""
//IF IsNull(ls_description) THEN ls_description = ""
//IF IsNull(ls_accept) THEN ls_accept = ""
//IF IsNull(ls_note) THEN ls_note = ""
 
////  VALIDATION 
//IF Trim(ls_title) = "" THEN
//   MessageBox("Validation", "Title is required!")
//   RETURN
//END IF
 
//IF Trim(ls_description) = "" THEN
//   MessageBox("Validation", "Description is required!")
//   RETURN
//END IF
 
//IF Trim(ls_accept) = "" THEN
//   MessageBox("Validation", "Acceptance Criteria is required!")
//   RETURN
//END IF
 
//IF IsNull(dw_task_meta.GetItemNumber(1, "assigned_to")) THEN
//   MessageBox("Validation", "Assigned To is required!")
//   RETURN
//END IF
 
//IF IsNull(dw_task_meta.GetItemNumber(1, "sprint_id")) OR &
//   dw_task_meta.GetItemNumber(1, "sprint_id") = 0 THEN
//   MessageBox("Validation", "Please select a valid Sprint!")
//   RETURN
//END IF
 
////  SPRINT VALIDATION

//ll_sprint_id = dw_task_meta.GetItemNumber(1, "sprint_id")
//ld_today     = Today()
 
//SELECT start_date, end_date, is_active
//INTO :ld_start_date, :ld_end_date, :li_is_active
//FROM kanban_sprint
//WHERE sprint_id = :ll_sprint_id
//USING SQLCA;
 
//IF SQLCA.SQLCode <> 0 THEN
//   MessageBox("DB Error", SQLCA.SQLErrText)
//   RETURN
//END IF
 
//IF li_is_active = 0 THEN
//   MessageBox("Validation", "This sprint is inactive.You cannot save tasks in an inactive sprint.")
//   RETURN
//END IF
 
//IF ld_today < ld_start_date THEN
//   MessageBox("Validation", "This sprint has not started yet. Start Date: " + String(ld_start_date))
//   RETURN
//END IF
 
//IF ld_today > ld_end_date THEN
//   MessageBox("Validation", &
//   "This sprint ended on " + String(ld_end_date) + &
//   ". You cannot save tasks in a closed sprint.")
//   RETURN
//END IF
 
////  GET TASK ID 
//ll_task_id = dw_task_content.GetItemNumber(1, "task_id")

////  SAVE TASK FIRST
//dw_task_meta.SetItem(1, "task_id", ll_task_id)
//dw_task_meta.SetItem(1, "updated_on", Now())
//dw_task_meta.SetItem(1, "kanban_task_title", ls_title)
//dw_task_meta.SetItem(1, "kanban_task_description", ls_description)
//dw_task_meta.SetItem(1, "kanban_task_notes", ls_note)
//dw_task_meta.SetItem(1, "kanban_task_acceptance_criteria", ls_accept)

//li_ret = dw_task_meta.Update()
 
//IF li_ret < 0 THEN
//   ROLLBACK USING SQLCA;
//   MessageBox("Error", SQLCA.SQLErrText)
//   RETURN
//END IF
 
//COMMIT USING SQLCA;
 
//// Get REAL task_id after save (critical for new task)
////ll_task_id = dw_task_meta.GetItemNumber(1, "task_id")
 
//IF IsNull(ll_task_id) OR ll_task_id = 0 THEN
//   MessageBox("Error", "Task ID not generated. Cannot save comment.")
//   RETURN
//END IF
 
//// Get commenter (Assigned To DDDW → user_id)
//ll_user_id = dw_task_meta.GetItemNumber(1, "assigned_to")
 
////COMMENT SECTION
//// EDIT EXISTING COMMENT 

//IF gn_edit_row > 0 THEN
//   ll_comment_id   = dw_comment_history.GetItemNumber(gn_edit_row, "comment_id")
//   ls_edit_comment = dw_comment_history.GetItemString(gn_edit_row, "comment_text")
	
//   IF IsNull(ls_edit_comment) THEN ls_edit_comment = ""
	
//   UPDATE task_comments
//   SET comment_text = :ls_edit_comment,
//       commented_on = GETDATE(),
//       commented_by = :ll_user_id
//   WHERE comment_id = :ll_comment_id
//   USING SQLCA;
 
//   IF SQLCA.SQLCode <> 0 THEN
//      ROLLBACK USING SQLCA;
//      MessageBox("DB Error", SQLCA.SQLErrText)
//      RETURN
//   END IF
 
//   dw_comment_history.Modify("comment_text.Protect=1")
//   gn_edit_row = 0
 
////  NEW COMMENT INSERT 

//ELSEIF Len(Trim(ls_note)) > 0 THEN
//   INSERT INTO task_comments
//   (task_id, comment_text, commented_on, commented_by)
//   VALUES
//   (:ll_task_id, :ls_note, GETDATE(), :ll_user_id)
//   USING SQLCA;
 
//   IF SQLCA.SQLCode <> 0 THEN
//      ROLLBACK USING SQLCA;
//      MessageBox("DB Error", SQLCA.SQLErrText)
//      RETURN
//   END IF
 
//   // Clear comment box after insert
//   dw_task_content.SetItem(1, "notes", "")
//   dw_task_content.AcceptText()
 
//END IF
 
//COMMIT USING SQLCA;

//MessageBox("Success", "Task saved successfully.")

//dw_comment_history.SetTransObject(SQLCA)
//dw_comment_history.Retrieve(ll_task_id)
 
//w_kanban.wf_load_board(gl_current_sprint_id)
 
//Close(w_task_view)

// new code

integer li_ret, li_is_active
long    ll_comment_id, ll_sprint_id, ll_user_id
string  ls_title, ls_description, ls_accept, ls_note, ls_edit_comment
date    ld_start_date, ld_end_date, ld_today
 

dw_task_content.AcceptText()
dw_task_meta.AcceptText()
dw_comment_history.AcceptText()
 

ls_title       = dw_task_content.GetItemString(1, "title")
ls_description = dw_task_content.GetItemString(1, "description")
ls_accept      = dw_task_content.GetItemString(1, "acceptance_criteria")
ls_note        = dw_task_content.GetItemString(1, "notes")
 
// Null safety

IF IsNull(ls_title) THEN ls_title = ""
IF IsNull(ls_description) THEN ls_description = ""
IF IsNull(ls_accept) THEN ls_accept = ""
IF IsNull(ls_note) THEN ls_note = ""

// VALIDATION – CONTENT

IF Trim(ls_title) = "" THEN
   MessageBox("Validation", "Title is required!")
   RETURN
END IF
 
IF Trim(ls_description) = "" THEN
   MessageBox("Validation", "Description is required!")
   RETURN
END IF
 
IF Trim(ls_accept) = "" THEN
   MessageBox("Validation", "Acceptance Criteria is required!")
   RETURN
END IF

// VALIDATION – META

IF IsNull(dw_task_meta.GetItemNumber(1, "assigned_to")) THEN
   MessageBox("Validation", "Assigned To is required!")
   RETURN
END IF
 
IF IsNull(dw_task_meta.GetItemNumber(1, "sprint_id")) OR &
   dw_task_meta.GetItemNumber(1, "sprint_id") = 0 THEN
   MessageBox("Validation", "Please select a valid Sprint!")
   RETURN
END IF
 

// SPRINT DATE & ACTIVE VALIDATION (kanban_sprint)

ll_sprint_id = dw_task_meta.GetItemNumber(1, "sprint_id")
ld_today     = Today()
 
SELECT start_date, end_date, is_active
INTO :ld_start_date, :ld_end_date, :li_is_active
FROM kanban_sprint
WHERE sprint_id = :ll_sprint_id
USING SQLCA;
 
IF SQLCA.SQLCode <> 0 THEN
   MessageBox("DB Error", SQLCA.SQLErrText)
   RETURN
END IF
 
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
 

SQLCA.AutoCommit = FALSE
 
// GET TASK ID

ll_task_id = dw_task_content.GetItemNumber(1, "task_id")
 
IF IsNull(ll_task_id) OR ll_task_id = 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", "Invalid Task ID.")
   RETURN
END IF
 
// SAVE / UPDATE TASK META

dw_task_meta.SetItem(1, "task_id", ll_task_id)
dw_task_meta.SetItem(1, "updated_on", Now())
dw_task_meta.SetItem(1, "kanban_task_title", ls_title)
dw_task_meta.SetItem(1, "kanban_task_description", ls_description)
dw_task_meta.SetItem(1, "kanban_task_notes", ls_note)
dw_task_meta.SetItem(1, "kanban_task_acceptance_criteria", ls_accept)
 
li_ret = dw_task_meta.Update()
 
IF li_ret < 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", SQLCA.SQLErrText)
   RETURN
END IF
 
// GET LOGGED-IN USER ID (FROM GLOBAL VARIABLE)
// gs_logged_user = username from login


IF IsNull(gs_logged_user) OR Trim(gs_logged_user) = "" THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", "Logged-in user not found.")
   RETURN
END IF
 
SELECT user_id
INTO :ll_user_id
FROM kanban_user
WHERE user_name = :gs_logged_user
USING SQLCA;
 
IF SQLCA.SQLCode <> 0 OR IsNull(ll_user_id) THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", "Unable to identify logged-in user.")
   RETURN
END IF
 
 
//  EDIT EXISTING COMMENT (Pen Button Used)

IF gn_edit_row > 0 THEN
 
   ll_comment_id   = dw_comment_history.GetItemNumber(gn_edit_row, "comment_id")
   ls_edit_comment = dw_comment_history.GetItemString(gn_edit_row, "comment_text")
 
   IF IsNull(ls_edit_comment) THEN ls_edit_comment = ""
 
   UPDATE task_comments
   SET comment_text = :ls_edit_comment,
       commented_on = GETDATE(),
       commented_by = :ll_user_id
   WHERE comment_id = :ll_comment_id
   USING SQLCA;
 
   IF SQLCA.SQLCode <> 0 THEN
      ROLLBACK USING SQLCA;
      MessageBox("DB Error", SQLCA.SQLErrText)
      RETURN
   END IF
 
   // Lock column again after edit
   dw_comment_history.Modify("comment_text.Protect=1")
   gn_edit_row = 0
 
//  NEW COMMENT INSERT

ELSEIF Len(Trim(ls_note)) > 0 THEN
 
   INSERT INTO task_comments
   (task_id, comment_text, commented_on, commented_by)
   VALUES
   (:ll_task_id, :ls_note, GETDATE(), :ll_user_id)
   USING SQLCA;
 
   IF SQLCA.SQLCode <> 0 THEN
      ROLLBACK USING SQLCA;
      MessageBox("DB Error", SQLCA.SQLErrText)
      RETURN
   END IF
 
   // Clear comment box after insert
   dw_task_content.SetItem(1, "notes", "")
   dw_task_content.AcceptText()
 
END IF
 

COMMIT USING SQLCA;
 
MessageBox("Success", "Task saved successfully.")
 
// Refresh comment history

dw_comment_history.SetTransObject(SQLCA)
dw_comment_history.Retrieve(ll_task_id)
 
 
w_kanban.wf_load_board(gl_current_sprint_id)

Close(w_task_view)

 
 
 
end event

type dw_task_meta from datawindow within w_task_view
integer x = 4133
integer y = 36
integer width = 1751
integer height = 2092
integer taborder = 10
string title = "none"
string dataobject = "d_task_view"
boolean vscrollbar = true
boolean border = false
boolean livescroll = true
end type

type ole_1 from olecontrol within w_task_view
boolean visible = false
integer x = 32
integer y = 2768
integer width = 352
integer height = 300
integer taborder = 40
boolean border = false
boolean focusrectangle = false
string binarykey = "w_task_view.win"
omactivation activation = activateondoubleclick!
omdisplaytype displaytype = displayascontent!
omcontentsallowed contentsallowed = containsany!
end type

type rr_2 from roundrectangle within w_task_view
long linecolor = 33554432
integer linethickness = 4
long fillcolor = 1073741824
integer x = 4037
integer y = 8
integer width = 1943
integer height = 2732
integer cornerheight = 40
integer cornerwidth = 46
end type


Start of PowerBuilder Binary Data Section : Do NOT Edit
0Aw_task_view.bin 
2B00000600e011cfd0e11ab1a1000000000000000000000000000000000003003e0009fffe00000006000000000000000000000001000000010000000000001000fffffffe00000000fffffffe0000000000000000fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdfffffffeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff006f00520074006f004500200074006e00790072000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050016ffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000fffffffe00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
1Aw_task_view.bin 
End of PowerBuilder Binary Data Section : No Source Expected After This Point
