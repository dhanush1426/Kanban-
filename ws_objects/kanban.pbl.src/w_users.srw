$PBExportHeader$w_users.srw
forward
global type w_users from window
end type
type st_page from statictext within w_users
end type
type cb_next from commandbutton within w_users
end type
type cb_prev from commandbutton within w_users
end type
type st_info from statictext within w_users
end type
type cb_add from commandbutton within w_users
end type
type st_1 from statictext within w_users
end type
type pb_delete from picturebutton within w_users
end type
type pb_2 from picturebutton within w_users
end type
type dw_grid from datawindow within w_users
end type
type dw_free from datawindow within w_users
end type
end forward

global type w_users from window
integer width = 5851
integer height = 3068
boolean titlebar = true
string title = "User Details"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
windowstate windowstate = maximized!
long backcolor = 553648127
string icon = "AppIcon!"
boolean center = true
st_page st_page
cb_next cb_next
cb_prev cb_prev
st_info st_info
cb_add cb_add
st_1 st_1
pb_delete pb_delete
pb_2 pb_2
dw_grid dw_grid
dw_free dw_free
end type
global w_users w_users

type variables

datastore ids_all
long gl_page = 1
long gl_limit = 3
long gl_total_rows = 0
end variables

forward prototypes
public subroutine of_apply_pagination ()
end prototypes

public subroutine of_apply_pagination ();long ll_start, ll_end
long ll_total_pages
long ll_rows_to_copy

IF gl_total_rows <= 0 THEN
    dw_grid.Reset()
    
    st_info.Text = "Showing 0 to 0 of 0 entries"
    st_page.Text = "Page 0 of 0"
    
    cb_prev.Enabled = FALSE
    cb_next.Enabled = FALSE
    
    RETURN
END IF

// CALCULATE START & END ROW
ll_start = ((gl_page - 1) * gl_limit) + 1
ll_end   = gl_page * gl_limit

// If end exceeds total rows, adjust
IF ll_end > gl_total_rows THEN
    ll_end = gl_total_rows
END IF

// Extra safety (avoid invalid range)
IF ll_start > gl_total_rows THEN
    ll_start = gl_total_rows
END IF

dw_grid.Reset()

// -------------------------------
// COPY ONLY REQUIRED PAGE ROWS
// FROM DATASTORE → DW_1
// -------------------------------
ll_rows_to_copy = ll_end - ll_start + 1

IF ll_rows_to_copy > 0 THEN
    ids_all.RowsCopy(ll_start, ll_end, Primary!, dw_grid, 1, Primary!)
END IF


st_info.Text = "Showing " + String(ll_start) + " to " + &
               String(ll_end) + " of " + String(gl_total_rows) + " entries"


// CALCULATE TOTAL PAGES
IF gl_limit > 0 THEN
    // Use decimal division for correct ceiling
    ll_total_pages = Ceiling( (gl_total_rows * 1.0) / gl_limit )
ELSE
    ll_total_pages = 1
END IF

// Safety: minimum 1 page if data exists
IF ll_total_pages <= 0 THEN
    ll_total_pages = 1
END IF

// UPDATE PAGE NUMBER TEXT
// Example: Page 1 of 2

st_page.Text = "Page " + String(gl_page) + " of " + String(ll_total_pages)


IF gl_page <= 1 THEN
    cb_prev.Enabled = FALSE
ELSE
    cb_prev.Enabled = TRUE
END IF

IF ll_end >= gl_total_rows THEN
    cb_next.Enabled = FALSE
ELSE
    cb_next.Enabled = TRUE
END IF
end subroutine

on w_users.create
this.st_page=create st_page
this.cb_next=create cb_next
this.cb_prev=create cb_prev
this.st_info=create st_info
this.cb_add=create cb_add
this.st_1=create st_1
this.pb_delete=create pb_delete
this.pb_2=create pb_2
this.dw_grid=create dw_grid
this.dw_free=create dw_free
this.Control[]={this.st_page,&
this.cb_next,&
this.cb_prev,&
this.st_info,&
this.cb_add,&
this.st_1,&
this.pb_delete,&
this.pb_2,&
this.dw_grid,&
this.dw_free}
end on

on w_users.destroy
destroy(this.st_page)
destroy(this.cb_next)
destroy(this.cb_prev)
destroy(this.st_info)
destroy(this.cb_add)
destroy(this.st_1)
destroy(this.pb_delete)
destroy(this.pb_2)
destroy(this.dw_grid)
destroy(this.dw_free)
end on

event open;dw_grid.SetTransObject(SQLCA)
dw_free.SetTransObject(SQLCA)

// Load grid
dw_grid.Retrieve()

// Prepare freeform in ADD mode
//dw_free.Reset()
//dw_free.InsertRow(0)
//dw_free.SetItem(1, "is_active", 1)
dw_free.visible=false
pb_2.visible=false
pb_delete.visible=false



// Create datastore object
ids_all = CREATE datastore
ids_all.DataObject = "dw_grid_users"
ids_all.SetTransObject(SQLCA)

// Retrieve ALL records once
ids_all.Retrieve()

// Get total row count
gl_total_rows = ids_all.RowCount()

// Set first page
gl_page = 1
gl_limit = 5

// Apply pagination (show first 5 rows)
of_apply_pagination()
end event

type st_page from statictext within w_users
integer x = 3013
integer y = 1800
integer width = 366
integer height = 96
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 16777215
alignment alignment = center!
boolean focusrectangle = false
end type

type cb_next from commandbutton within w_users
integer x = 3383
integer y = 1792
integer width = 320
integer height = 96
integer taborder = 40
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Next >"
end type

event clicked;// Check if last page
IF (gl_page * gl_limit) >= gl_total_rows THEN
    RETURN
END IF

// Move to next page
gl_page ++

// Apply pagination
of_apply_pagination()
end event

type cb_prev from commandbutton within w_users
integer x = 2615
integer y = 1792
integer width = 384
integer height = 100
integer taborder = 40
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "< Previous"
end type

event clicked;// Check if first page
IF gl_page <= 1 THEN
    RETURN
END IF

// Move to previous page
gl_page --

// Apply pagination
of_apply_pagination()
end event

type st_info from statictext within w_users
integer x = 78
integer y = 1760
integer width = 1074
integer height = 100
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 16777215
boolean focusrectangle = false
end type

type cb_add from commandbutton within w_users
integer x = 3291
integer y = 256
integer width = 448
integer height = 112
integer taborder = 10
integer textsize = -12
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Add User"
end type

event clicked;dw_free.visible=true
pb_2.visible=true
pb_delete.visible=true
dw_free.setfocus()
dw_free.Reset()
dw_free.InsertRow(0)
dw_free.SetItem(1, "is_active", 1)
end event

type st_1 from statictext within w_users
integer x = 82
integer y = 192
integer width = 631
integer height = 116
integer textsize = -16
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 16777215
string text = "User Details"
boolean focusrectangle = false
end type

type pb_delete from picturebutton within w_users
integer x = 4718
integer y = 1760
integer width = 352
integer height = 120
integer taborder = 30
integer textsize = -12
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string pointer = "HyperLink!"
string text = "Delete"
boolean originalsize = true
vtextalign vtextalign = vcenter!
end type

event clicked;long ll_row
long ll_ans

ll_row = dw_grid.GetRow()

IF ll_row <= 0 THEN
    MessageBox("Info", "Please select a row to delete.")
    RETURN
END IF


ll_ans = MessageBox("Confirm Delete", &
                    "Are you sure you want to delete this record?", &
                    Question!, YesNo!)

IF ll_ans = 2 THEN  
    RETURN
END IF


dw_grid.DeleteRow(ll_row)

IF dw_grid.Update() = 1 THEN
    COMMIT;
    MessageBox("Deleted", "Record deleted successfully!")
ELSE
    ROLLBACK;
    MessageBox("Error", "Delete failed. Please check.")
END IF


dw_free.Retrieve(0)
dw_free.InsertRow(0)
dw_grid.Retrieve()

end event

type pb_2 from picturebutton within w_users
integer x = 4306
integer y = 1760
integer width = 311
integer height = 120
integer taborder = 30
integer textsize = -12
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string pointer = "HyperLink!"
string text = " Save"
boolean originalsize = true
vtextalign vtextalign = vcenter!
long textcolor = 33554432
end type

event clicked;string ls_email
string ls_username,ls_password
string ls_role
long ll_row

dw_free.AcceptText()

ll_row = dw_free.GetRow()
ls_email = Lower(Trim(dw_free.GetItemString(ll_row, "email")))
//ls_password=Lower(Trim(dw_free.getitemstring(ll_row,"user_password")))
dw_free.AcceptText()

ll_row = dw_free.GetRow()

// ---- Email ----
ls_email = Lower(Trim(dw_free.GetItemString(ll_row, "email")))
IF IsNull(ls_email) OR ls_email = "" THEN
   MessageBox("Validation", "Email is required.")
   RETURN
END IF

// ---- User Name ----
ls_username = Trim(dw_free.GetItemString(ll_row, "user_name"))
IF IsNull(ls_username) OR ls_username = "" THEN
   MessageBox("Validation", "User Name is required.")
   RETURN
END IF

// ---- Role ----
ls_role = Trim(dw_free.GetItemString(ll_row, "role"))
IF IsNull(ls_role) OR ls_role = "" THEN
   MessageBox("Validation", "Role is required.")
   RETURN
END IF

IF ls_email = "" THEN
    MessageBox("Validation", "Email is required.")
    RETURN
END IF
IF Pos(ls_email, "@") <= 1 THEN
    MessageBox("Validation", "Invalid email format.")
    RETURN
END IF

IF LastPos(ls_email, ".") <= Pos(ls_email, "@") + 1 THEN
    MessageBox("Validation", "Invalid email format.")
    RETURN
END IF

IF Right(ls_email, 4) <> ".com" THEN
    MessageBox("Validation", "Email must end with .com")
    RETURN
END IF

//IF IsNull(ls_password) OR ls_password = "" THEN
//   MessageBox("Validation", "password is required.")
//   RETURN
//END IF


IF dw_free.ModifiedCount() = 0 THEN
    MessageBox("Info", "No changes to save.")
    RETURN
END IF

IF dw_free.Update() > 0 THEN
    COMMIT USING SQLCA;
    MessageBox("Success", "Saved successfully.")
  
    dw_grid.Retrieve()  
   dw_free.retrieve(0)
	dw_free.insertrow(0)
ELSE
    ROLLBACK USING SQLCA;
    MessageBox("Error", "Save failed.")
END IF

end event

type dw_grid from datawindow within w_users
integer x = 64
integer y = 404
integer width = 3698
integer height = 1324
integer taborder = 20
string title = "none"
string dataobject = "dw_grid_users"
boolean hscrollbar = true
boolean vscrollbar = true
end type

event clicked;//long ll_id
////If row <= 0   then return 
////If this.isselected(row)= True then 
////	this.selectrow(row,False)
////Else 
	
////	this.selectrow(0,False )
////	this.selectrow(row,True )
//	dw_free.insertrow(0)
//	ll_id=dw_grid.getitemnumber(row,"user_id")
//	IF ll_id <= 0 THEN
//	messagebox("error","couldn't select")
//end if
	
//	dw_free.settransobject(sqlca)
//	dw_free.retrieve(ll_id)
	
	
	
	
//End if

end event

event buttonclicked;CHOOSE CASE dwo.Name
	case 'b_edit' 
dw_free.visible=true
pb_2.visible=true
pb_delete.visible=true
long ll_id
	dw_free.insertrow(0)
	ll_id=dw_grid.getitemnumber(row,"user_id")
	IF ll_id <= 0 THEN
	messagebox("error","couldn't select")
end if
	
	dw_free.settransobject(sqlca)
	dw_free.retrieve(ll_id)
	case 'b_active' 
     dw_grid.AcceptText()
		dw_grid.SetItem(row,"is_active",1)
		IF dw_grid.Update() = 1 THEN
			COMMIT;
			MessageBox("Success"," Activated")
			dw_grid.Retrieve()
		ELSE
			ROLLBACK;
			MessageBox("Error","Failed to Activate ")
		END IF
CASE "b_inactive"

		dw_grid.AcceptText()
		dw_grid.SetItem(row,"is_active",0)
		IF dw_grid.Update() = 1 THEN
			COMMIT;
			MessageBox("Success"," inActivated")
			dw_grid.Retrieve()
		ELSE
			ROLLBACK;
			MessageBox("Error","Failed to inActivate ")
		END IF

end choose


end event

type dw_free from datawindow within w_users
integer x = 3840
integer y = 400
integer width = 1783
integer height = 1328
integer taborder = 10
string title = "none"
string dataobject = "dw_freeform_users"
boolean livescroll = true
end type

