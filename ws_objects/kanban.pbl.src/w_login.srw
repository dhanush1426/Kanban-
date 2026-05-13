$PBExportHeader$w_login.srw
forward
global type w_login from window
end type
type cb_eye from commandbutton within w_login
end type
type shl_1 from statichyperlink within w_login
end type
type st_3 from statictext within w_login
end type
type pb_1 from picturebutton within w_login
end type
type sle_password from singlelineedit within w_login
end type
type sle_username from singlelineedit within w_login
end type
type st_2 from statictext within w_login
end type
type st_1 from statictext within w_login
end type
end forward

global type w_login from window
integer width = 2094
integer height = 1256
boolean titlebar = true
string title = "Login"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
long backcolor = 16777215
string icon = "AppIcon!"
boolean center = true
cb_eye cb_eye
shl_1 shl_1
st_3 st_3
pb_1 pb_1
sle_password sle_password
sle_username sle_username
st_2 st_2
st_1 st_1
end type
global w_login w_login

type variables
boolean ib_showpassword
end variables

on w_login.create
this.cb_eye=create cb_eye
this.shl_1=create shl_1
this.st_3=create st_3
this.pb_1=create pb_1
this.sle_password=create sle_password
this.sle_username=create sle_username
this.st_2=create st_2
this.st_1=create st_1
this.Control[]={this.cb_eye,&
this.shl_1,&
this.st_3,&
this.pb_1,&
this.sle_password,&
this.sle_username,&
this.st_2,&
this.st_1}
end on

on w_login.destroy
destroy(this.cb_eye)
destroy(this.shl_1)
destroy(this.st_3)
destroy(this.pb_1)
destroy(this.sle_password)
destroy(this.sle_username)
destroy(this.st_2)
destroy(this.st_1)
end on

type cb_eye from commandbutton within w_login
integer x = 1115
integer y = 728
integer width = 146
integer height = 92
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
string text = "👁"
end type

event clicked;IF ib_showpassword = FALSE THEN
  
    sle_password.Password = FALSE
    ib_showpassword = TRUE
    
   
    cb_eye.Text = "🔒" 
ELSE

    sle_password.Password = TRUE
    ib_showpassword = FALSE
    
    
    cb_eye.Text = "👁" 
END IF

end event

type shl_1 from statichyperlink within w_login
integer x = 1289
integer y = 736
integer width = 576
integer height = 84
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
boolean underline = true
string pointer = "HyperLink!"
long textcolor = 134217856
long backcolor = 553648127
string text = "Forget Password?"
alignment alignment = center!
boolean focusrectangle = false
end type

event clicked;Open(w_forgetpassword)
end event

type st_3 from statictext within w_login
integer x = 631
integer y = 60
integer width = 773
integer height = 132
integer textsize = -18
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 553648127
string text = "Kanban Board"
alignment alignment = center!
boolean focusrectangle = false
end type

type pb_1 from picturebutton within w_login
integer x = 786
integer y = 912
integer width = 352
integer height = 136
integer taborder = 30
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
string text = " Login"
boolean default = true
boolean originalsize = true
vtextalign vtextalign = vcenter!
end type

event clicked;//string  ls_username, ls_password, ls_role
//integer li_count

//ls_username = Trim(sle_username.Text)
//ls_password = Trim(sle_password.Text)

//// Basic validation
//IF ls_username = "" OR ls_password = "" THEN
//    MessageBox("Login", "Enter Username and Password")
//    RETURN
//END IF

//// Check user
//SELECT COUNT(*)
//INTO :li_count
//FROM kanban_user
//WHERE user_name = :ls_username
//AND user_password = :ls_password
//AND is_active = 1;

//IF li_count = 0 THEN
//    MessageBox("Login Failed", "Invalid Username or Password")
//    RETURN
//END IF

//// Get role
//SELECT role
//INTO :ls_role
//FROM kanban_user
//WHERE user_name = :ls_username;

//// Store globally 
//gnv_role = ls_role
//gs_logged_user = ls_username 

//// Open main window
//Open(w_main)

//// Close login window
//Close(w_login)
string  ls_email, ls_password
string  ls_role, ls_username
integer li_count

ls_email    = Trim(sle_username.Text)   // your login field (email)
ls_password = Trim(sle_password.Text)

// Basic validation
IF ls_email = "" OR ls_password = "" THEN
    MessageBox("Login", "Enter Email and Password")
    RETURN
END IF

// Check user using EMAIL
SELECT COUNT(*)
INTO :li_count
FROM kanban_user
WHERE email = :ls_email
AND user_password = :ls_password
AND is_active = 1;

IF li_count = 0 THEN
    MessageBox("Login Failed", "Invalid Email or Password")
    RETURN
END IF

// Get role and username together
SELECT role, user_name
INTO :ls_role, :ls_username
FROM kanban_user
WHERE email = :ls_email;

// Store globally
gnv_role = ls_role
gs_logged_user = ls_username   

// Open main window
Open(w_main)

// Close login window
Close(w_login)


end event

type sle_password from singlelineedit within w_login
integer x = 229
integer y = 724
integer width = 864
integer height = 108
integer taborder = 20
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
boolean password = true
borderstyle borderstyle = stylelowered!
end type

type sle_username from singlelineedit within w_login
integer x = 224
integer y = 412
integer width = 1623
integer height = 112
integer taborder = 10
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type st_2 from statictext within w_login
integer x = 114
integer y = 624
integer width = 448
integer height = 84
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 553648127
string text = "Password:"
alignment alignment = right!
boolean focusrectangle = false
end type

type st_1 from statictext within w_login
integer x = 133
integer y = 296
integer width = 434
integer height = 92
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 553648127
string text = "User Mail:"
alignment alignment = right!
boolean focusrectangle = false
end type

