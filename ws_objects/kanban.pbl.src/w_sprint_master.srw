$PBExportHeader$w_sprint_master.srw
forward
global type w_sprint_master from window
end type
type st_page from statictext within w_sprint_master
end type
type cb_next from commandbutton within w_sprint_master
end type
type cb_prev from commandbutton within w_sprint_master
end type
type st_info from statictext within w_sprint_master
end type
type pb_1 from picturebutton within w_sprint_master
end type
type st_1 from statictext within w_sprint_master
end type
type dw_1 from datawindow within w_sprint_master
end type
type dw_2 from datawindow within w_sprint_master
end type
end forward

global type w_sprint_master from window
integer width = 6432
integer height = 2740
boolean titlebar = true
string title = "Sprint Master"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
windowstate windowstate = maximized!
long backcolor = 16777215
string icon = "AppIcon!"
boolean center = true
st_page st_page
cb_next cb_next
cb_prev cb_prev
st_info st_info
pb_1 pb_1
st_1 st_1
dw_1 dw_1
dw_2 dw_2
end type
global w_sprint_master w_sprint_master

type variables
Long il_sid ,il_newrow

datastore ids_all
long gl_page = 1
long gl_limit = 5
long gl_total_rows = 0
end variables

forward prototypes
public subroutine of_apply_pagination ()
end prototypes

public subroutine of_apply_pagination ();long ll_start, ll_end
long ll_total_pages
long ll_rows_to_copy

IF gl_total_rows <= 0 THEN
    dw_1.Reset()
    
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

dw_1.Reset()

// -------------------------------
// COPY ONLY REQUIRED PAGE ROWS
// FROM DATASTORE → DW_1
// -------------------------------
ll_rows_to_copy = ll_end - ll_start + 1

IF ll_rows_to_copy > 0 THEN
    ids_all.RowsCopy(ll_start, ll_end, Primary!, dw_1, 1, Primary!)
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

on w_sprint_master.create
this.st_page=create st_page
this.cb_next=create cb_next
this.cb_prev=create cb_prev
this.st_info=create st_info
this.pb_1=create pb_1
this.st_1=create st_1
this.dw_1=create dw_1
this.dw_2=create dw_2
this.Control[]={this.st_page,&
this.cb_next,&
this.cb_prev,&
this.st_info,&
this.pb_1,&
this.st_1,&
this.dw_1,&
this.dw_2}
end on

on w_sprint_master.destroy
destroy(this.st_page)
destroy(this.cb_next)
destroy(this.cb_prev)
destroy(this.st_info)
destroy(this.pb_1)
destroy(this.st_1)
destroy(this.dw_1)
destroy(this.dw_2)
end on

event open;//dw_1.settransobject(Sqlca)
//dw_1.retrieve()
dw_2.settransobject(Sqlca)
dw_2.visible=false

// Create datastore object
ids_all = CREATE datastore
ids_all.DataObject = "d_sprint_grid"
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

type st_page from statictext within w_sprint_master
integer x = 3301
integer y = 1864
integer width = 398
integer height = 84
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

type cb_next from commandbutton within w_sprint_master
integer x = 3703
integer y = 1848
integer width = 297
integer height = 112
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

type cb_prev from commandbutton within w_sprint_master
integer x = 2949
integer y = 1848
integer width = 352
integer height = 112
integer taborder = 30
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

type st_info from statictext within w_sprint_master
integer x = 251
integer y = 1792
integer width = 1266
integer height = 92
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

type pb_1 from picturebutton within w_sprint_master
integer x = 3461
integer y = 176
integer width = 553
integer height = 132
integer taborder = 10
integer textsize = -12
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Add Sprint"
boolean originalsize = true
vtextalign vtextalign = vcenter!
long backcolor = 553648127
end type

event clicked;long ll_maxsprint
ll_maxsprint = long(dw_1.getitemnumber(dw_1.rowcount(),"compute_max"))
dw_2.visible = true
//rr_2.visible= true

dw_2.reset() // to clear the data if presenr           
il_newrow = dw_2.insertrow(0)
dw_2.scrolltorow(il_newrow)
dw_2.setitem(il_newrow,"sprint_id",long(ll_maxsprint+1))


end event

type st_1 from statictext within w_sprint_master
integer x = 251
integer y = 164
integer width = 718
integer height = 116
integer textsize = -16
integer weight = 700
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 16777215
string text = "Sprint Details"
boolean focusrectangle = false
end type

type dw_1 from datawindow within w_sprint_master
integer x = 242
integer y = 332
integer width = 3781
integer height = 1472
integer taborder = 20
string title = "none"
string dataobject = "d_sprint_grid"
boolean livescroll = true
end type

event buttonclicked;IF row <= 0 THEN
	MessageBox("Error","Invalid Data To Update")
	RETURN
END IF

CHOOSE CASE dwo.Name
	CASE "b_edit"
		//rr_2.visible=true

		dw_2.reset()
		il_sid = dw_1.GetItemNumber(row,"sprint_id")
		dw_2.Visible = TRUE
		dw_2.Retrieve(il_sid)
		

	CASE "b_active"

		dw_1.AcceptText()
		dw_1.SetItem(row,"is_active",1)//made it active

		IF dw_1.Update() = 1 THEN
			COMMIT;
			MessageBox("Success","Sprint Activated")
			dw_1.Retrieve()
		ELSE
			ROLLBACK;
			MessageBox("Error","Failed to Activate sprint")
		END IF
		CASE "b_inactive"

		dw_1.AcceptText()
		dw_1.SetItem(row,"is_active",0)//made it in-active

		IF dw_1.Update() = 1 THEN
			COMMIT;
			MessageBox("Success","Sprint Inactivated")
			dw_1.Retrieve()
		ELSE
			ROLLBACK;
			MessageBox("Error","Failed to Inactivate sprint")
		END IF
END CHOOSE


end event

type dw_2 from datawindow within w_sprint_master
integer x = 4206
integer y = 332
integer width = 1563
integer height = 1624
integer taborder = 30
boolean bringtotop = true
string title = "none"
string dataobject = "d_sprint_form"
boolean controlmenu = true
boolean minbox = true
boolean livescroll = true
end type

event itemchanged;date ld_start, ld_end, ld_today
ld_today = today()

choose case dwo.Name

	case "sprint_name"
		IF Trim(data) = "" THEN
			MessageBox("Info", "Sprint Name cannot be empty")
		END IF
	case "start_date"
		ld_start = date(data)
		if(ld_start < ld_today) then 
			Messagebox("error","Newly adding Spring Must Not be Created in Past Dates")
		end if
end choose


end event

event buttonclicked;long     ll_row
date     ld_start, ld_end
long ll_activity_status

dw_2.AcceptText()
ll_row = dw_2.GetRow()

IF ll_row <= 0 THEN
	MessageBox("Error", "No data to save")
	RETURN
END IF

IF IsNull(dw_2.GetItemString(ll_row,"sprint_name")) OR &
   Trim(dw_2.GetItemString(ll_row,"sprint_name")) = "" THEN
	MessageBox("Error","Sprint Name is required")
	dw_2.SetColumn("sprint_name")
	RETURN
END IF

ld_start = dw_2.GetItemdate(ll_row,"start_date")
ld_end   = dw_2.GetItemdate(ll_row,"end_date")

IF isnull(ld_start ) THEN
	MessageBox("Error","Start Date is required")
	dw_2.SetColumn("start_date")
	RETURN
END IF

IF isnull(ld_end)THEN
	MessageBox("Error","End Date is required")
	dw_2.SetColumn("end_date")
	RETURN
END IF

IF ld_end < ld_start THEN
	MessageBox("Error","End Date cannot be before Start Date")
	dw_2.SetColumn("end_date")
	RETURN
END IF
ll_activity_status= dw_2.getitemnumber(ll_row,"is_active")
if isnull(ll_activity_status)  then
	dw_2.SetItem(ll_row,"is_active",0)// make it inactive by default
end if 
if dw_2.modifiedcount()=0  then
	Messagebox("error","No Changes Made to Update")
	return
end if

IF dw_2.Update() = 1 THEN
	COMMIT;
	dw_1.Retrieve()
	MessageBox("Success","Sprint saved successfully")
	dw_2.visible=false
ELSE
	ROLLBACK;
	MessageBox("Error","Save failed")
END IF

end event

