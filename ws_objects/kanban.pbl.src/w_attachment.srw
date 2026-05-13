$PBExportHeader$w_attachment.srw
forward
global type w_attachment from window
end type
type ole_1 from olecontrol within w_attachment
end type
type dw_1 from datawindow within w_attachment
end type
type cb_2 from commandbutton within w_attachment
end type
end forward

global type w_attachment from window
integer width = 3296
integer height = 2248
boolean titlebar = true
string title = "Attachments"
boolean controlmenu = true
boolean minbox = true
windowtype windowtype = popup!
long backcolor = 67108864
string icon = "AppIcon!"
boolean center = true
ole_1 ole_1
dw_1 dw_1
cb_2 cb_2
end type
global w_attachment w_attachment

type variables
blob ib_attachment_data
string is_attachment_name
boolean ib_file_selected
end variables

on w_attachment.create
this.ole_1=create ole_1
this.dw_1=create dw_1
this.cb_2=create cb_2
this.Control[]={this.ole_1,&
this.dw_1,&
this.cb_2}
end on

on w_attachment.destroy
destroy(this.ole_1)
destroy(this.dw_1)
destroy(this.cb_2)
end on

event open;long ll_task_id
ll_task_id= Message.Doubleparm

dw_1.settransobject(sqlca)
dw_1.retrieve(ll_task_id)
end event

type ole_1 from olecontrol within w_attachment
boolean visible = false
integer x = 187
integer y = 1336
integer width = 503
integer height = 864
integer taborder = 60
borderstyle borderstyle = stylelowered!
boolean focusrectangle = false
string binarykey = "w_attachment.win"
omactivation activation = activateondoubleclick!
omdisplaytype displaytype = displayascontent!
omcontentsallowed contentsallowed = containsany!
end type

type dw_1 from datawindow within w_attachment
integer x = 187
integer y = 184
integer width = 2542
integer height = 1104
integer taborder = 40
string title = "none"
string dataobject = "d_attachements_grid"
boolean hscrollbar = true
boolean vscrollbar = true
borderstyle borderstyle = stylelowered!
end type

event doubleclicked;long ll_attachment_id
integer li_file
string ls_tempfile, ls_dir
long ll_blobsize

ls_dir = "c:\temp\"

IF row <= 0 THEN RETURN

IF dwo.Name = "file_name" THEN

   IF NOT DirectoryExists(ls_dir) THEN
      CreateDirectory(ls_dir)
   END IF

   ll_attachment_id = dw_1.GetItemNumber(row, "attachment_id")

   SELECT file_data
   INTO :ib_attachment_data
   FROM task_attachments
   WHERE attachment_id = :ll_attachment_id
   USING SQLCA;

   IF SQLCA.SQLCode <> 0 THEN
      MessageBox("Error", "Unable to retrieve file.")
      RETURN
   END IF

   ll_blobsize = Len(ib_attachment_data)

   IF ll_blobsize <= 0 THEN
      MessageBox("Error", "Blob is empty.")
      RETURN
   END IF

   ls_tempfile = ls_dir + dw_1.GetItemString(row, "file_name")

   li_file = FileOpen(ls_tempfile, StreamMode!, Write!, LockWrite!, Replace!)

   IF li_file <= 0 THEN
      MessageBox("Error", "Unable to create temp file.")
      RETURN
   END IF

   FileWriteEx(li_file, ib_attachment_data, ll_blobsize)

   FileClose(li_file)

   Run('cmd.exe /c start "" "' + ls_tempfile + '"')

END IF
end event

type cb_2 from commandbutton within w_attachment
integer x = 1115
integer y = 1444
integer width = 549
integer height = 180
integer taborder = 40
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "ADD"
end type

event clicked;// -----------------------------------
// DECLARATIONS
// -----------------------------------
string ls_path, ls_file, ls_filetype
long ll_ret, ll_task_id, ll_filesize
long ll_attachment_id
integer li_fnum
datetime ldt_now
integer li_dotpos

// -----------------------------------
// SELECT FILE
// -----------------------------------
ll_ret = GetFileOpenName("Select File", ls_path, ls_file, "PDF (*.pdf)")

IF ll_ret <> 1 OR ls_file = "" THEN RETURN

// -----------------------------------
// GET FILE SIZE
// -----------------------------------
ll_filesize = FileLength(ls_file)

// -----------------------------------
// OPEN FILE
// -----------------------------------
li_fnum = FileOpen(ls_file, StreamMode!, Read!)

IF li_fnum <= 0 THEN
   MessageBox("Error", "Cannot open file.")
   RETURN
END IF

// -----------------------------------
// ALLOCATE BLOB MEMORY
// -----------------------------------
ib_attachment_data = Blob(Space(ll_filesize))

// -----------------------------------
// READ FULL FILE (VERY IMPORTANT)
// -----------------------------------
FileReadEx(li_fnum, ib_attachment_data, ll_filesize)

FileClose(li_fnum)

// -----------------------------------
// FILE TYPE
// -----------------------------------
li_dotpos = LastPos(ls_file, ".")

IF li_dotpos > 0 THEN
   ls_filetype = Lower(Mid(ls_file, li_dotpos + 1))
ELSE
   ls_filetype = "unknown"
END IF

// -----------------------------------
// INSERT RECORD
// -----------------------------------
ll_task_id = 100019   // change if needed
ldt_now = DateTime(Today(), Now())

SQLCA.AutoCommit = FALSE

INSERT INTO task_attachments
(
   task_id,
   file_name,
   file_type,
   uploaded_on
)
VALUES
(
   :ll_task_id,
   :ls_file,      // only file name
   :ls_filetype,
   :ldt_now
)
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", SQLCA.SQLErrText)
   RETURN
END IF

// -----------------------------------
// GET LAST INSERTED ID (SAFE)
// -----------------------------------
SELECT SCOPE_IDENTITY()
INTO :ll_attachment_id
FROM task_attachments
USING SQLCA;

// -----------------------------------
// UPDATE BLOB
// -----------------------------------
UPDATEBLOB task_attachments
SET file_data = :ib_attachment_data
WHERE attachment_id = :ll_attachment_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Error", "Upload failed.")
   RETURN
END IF

COMMIT USING SQLCA;
SQLCA.AutoCommit = TRUE

MessageBox("Success", "Attachment saved successfully.")
dw_1.Retrieve()
end event


Start of PowerBuilder Binary Data Section : Do NOT Edit
06w_attachment.bin 
2B00000600e011cfd0e11ab1a1000000000000000000000000000000000003003e0009fffe00000006000000000000000000000001000000010000000000001000fffffffe00000000fffffffe0000000000000000fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdfffffffeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff006f00520074006f004500200074006e00790072000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050016ffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000fffffffe00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
16w_attachment.bin 
End of PowerBuilder Binary Data Section : No Source Expected After This Point
