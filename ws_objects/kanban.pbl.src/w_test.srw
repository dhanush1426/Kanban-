$PBExportHeader$w_test.srw
forward
global type w_test from window
end type
type sle_id from singlelineedit within w_test
end type
type cb_2 from commandbutton within w_test
end type
type cb_1 from commandbutton within w_test
end type
type dw_1 from datawindow within w_test
end type
end forward

global type w_test from window
accessiblerole accessiblerole = defaultrole!
integer x = 0
integer y = 0
integer width = 3378
integer height = 1768
boolean enabled = true
boolean titlebar = true
string title = "Untitled"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean hscrollbar = false
boolean vscrollbar = false
boolean resizable = true
boolean border = true
windowtype windowtype = main!
windowstate windowstate = normal!
long backcolor = 67108864
string icon = "AppIcon!"
integer unitsperline = 0
integer linesperpage = 0
integer unitspercolumn = 0
integer columnsperpage = 0
boolean bringtotop = false
boolean toolbarvisible = true
toolbaralignment toolbaralignment = alignattop!
integer toolbarx = 0
integer toolbary = 0
integer toolbarwidth = 0
integer toolbarheight = 0
boolean righttoleft = false
boolean keyboardicon = true
boolean clientedge = false
boolean palettewindow = false
boolean contexthelp = false
boolean center = true
integer transparency = 0
windowanimationstyle openanimation = noanimation!
windowanimationstyle closeanimation = noanimation!
integer animationtime = 200
windowdockoptions windowdockoptions = windowdockoptionall!
windowdockstate windowdockstate = windowdockstatedocked!
long tabbeddocumenttabsareacolor = 1073741824
long tabbeddocumenttabsareagradientcolor = 1073741824
boolean tabbeddocumenttabsareagradientvert = false
long tabbedwindowtabsareacolor = 1073741824
long tabbedwindowtabsareagradientcolor = 1073741824
boolean tabbedwindowtabsareagradientvert = false
long titlebaractivecolor = 134217730
long titlebaractivegradientcolor = 134217730
boolean titlebaractivegradientvert = false
long titlebaractivetextcolor = 0
long titlebarinactivecolor = 134217731
long titlebarinactivegradientcolor = 134217731
boolean titlebarinactivegradientvert = false
long titlebarinactivetextcolor = 0
windowdocktabshape tabbeddocumenttabshape = windowdocktabrectangular!
windowdocktabclosebutton tabbeddocumenttabclosebutton = windowdocktabclosebuttononactive!
boolean tabbeddocumenttabicon = true
boolean tabbeddocumenttabscroll = false
windowdocktabshape tabbedwindowtabshape = windowdocktabrectangular!
windowdocktabclosebutton tabbedwindowtabclosebutton = windowdocktabclosebuttonnone!
boolean tabbedwindowtabicon = true
boolean tabbedwindowtabscroll = false
boolean tabbeddocumenttabcolorsusetheme = true
long tabbeddocumentactivetabbackcolor = 1073741824
long tabbeddocumentactivetabgradientbackcolor = 1073741824
long tabbeddocumentactivetabtextcolor = 0
long tabbeddocumentinactivetabbackcolor = 67108864
long tabbeddocumentinactivetabgradientbackcolor = 67108864
long tabbeddocumentinactivetabtextcolor = 0
long tabbeddocumentmouseovertabbackcolor = 67108864
long tabbeddocumentmouseovertabgradientbackcolor = 67108864
long tabbeddocumentmouseovertabtextcolor = 0
boolean tabbedwindowtabcolorsusetheme = true
long tabbedwindowactivetabbackcolor = 1073741824
long tabbedwindowactivetabgradientbackcolor = 1073741824
long tabbedwindowactivetabtextcolor = 0
long tabbedwindowinactivetabbackcolor = 67108864
long tabbedwindowinactivetabgradientbackcolor = 67108864
long tabbedwindowinactivetabtextcolor = 0
long tabbedwindowmouseovertabbackcolor = 67108864
long tabbedwindowmouseovertabgradientbackcolor = 67108864
long tabbedwindowmouseovertabtextcolor = 0
boolean toolbarinsheet = false
boolean tabbedview = false
boolean maximizealltabbedsheets = false
boolean displaymenuasribbonbar = false
boolean sheetlistvisible = true
integer sheetlistimagesize = 0
string sheetlistimage = "RibbonSmallButtonDefault!"
string sheetlisttext = "SheetList"
string sheetlistpaneltext = "SheetList"
sle_id sle_id
cb_2 cb_2
cb_1 cb_1
dw_1 dw_1
end type
global w_test w_test

type variables
blob ib_file
string is_filename
end variables

on w_test.create
this.sle_id=create sle_id
this.cb_2=create cb_2
this.cb_1=create cb_1
this.dw_1=create dw_1
this.Control[]={this.sle_id,&
this.cb_2,&
this.cb_1,&
this.dw_1}
end on

on w_test.destroy
destroy(this.sle_id)
destroy(this.cb_2)
destroy(this.cb_1)
destroy(this.dw_1)
end on

type sle_id from singlelineedit within w_test
integer x = 443
integer y = 108
integer width = 718
integer height = 112
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type cb_2 from commandbutton within w_test
integer x = 955
integer y = 1192
integer width = 402
integer height = 112
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "view"
end type

event clicked;long ll_id
integer li_file
string ls_temp
long ll_size

ll_id = Long(sle_id.Text)

// Retrieve blob
SELECT file_data
INTO :ib_file
FROM blob_test
WHERE id = :ll_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   MessageBox("Error", "Not found.")
   RETURN
END IF

ll_size = Len(ib_file)

MessageBox("Blob Size From DB", String(ll_size))

ls_temp = "C:\temp\test_blob.pdf"

li_file = FileOpen(ls_temp, StreamMode!, Write!, LockWrite!, Replace!)

IF li_file <= 0 THEN
   MessageBox("Error", "Cannot create temp file.")
   RETURN
END IF

FileWriteEx(li_file, ib_file, ll_size)

FileClose(li_file)

MessageBox("Written Size", String(FileLength(ls_temp)))

Run('cmd.exe /c start "" "' + ls_temp + '"')
end event

type cb_1 from commandbutton within w_test
integer x = 503
integer y = 1192
integer width = 402
integer height = 112
integer taborder = 20
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "add"
end type

event clicked;string ls_path, ls_file
long ll_filesize
integer li_fnum
long ll_id

SQLCA.AutoCommit = FALSE

IF GetFileOpenName("Select File", ls_path, ls_file, "PDF (*.pdf)") <> 1 THEN RETURN

ll_filesize = FileLength(ls_file)

li_fnum = FileOpen(ls_file, StreamMode!, Read!, LockRead!)

IF li_fnum <= 0 THEN
   MessageBox("Error", "Cannot open file.")
   RETURN
END IF

ib_file = Blob(Space(ll_filesize))

FileReadEx(li_fnum, ib_file, ll_filesize)

FileClose(li_fnum)

// Step 1: Insert row WITHOUT blob
INSERT INTO blob_test (file_name)
VALUES (:ls_file)
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("Insert Error", SQLCA.SQLErrText)
   RETURN
END IF

// Step 2: Get last inserted id safely for test
SELECT MAX(id)
INTO :ll_id
FROM blob_test
USING SQLCA;

// Step 3: Update blob properly
UPDATEBLOB blob_test
SET file_data = :ib_file
WHERE id = :ll_id
USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
   ROLLBACK USING SQLCA;
   MessageBox("UpdateBlob Error", SQLCA.SQLErrText)
   RETURN
END IF

COMMIT USING SQLCA;
SQLCA.AutoCommit = TRUE

MessageBox("Success", "Saved ID: " + String(ll_id))
end event

type dw_1 from datawindow within w_test
integer x = 110
integer y = 296
integer width = 2734
integer height = 860
integer taborder = 10
string title = "none"
string dataobject = "d_blob"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

