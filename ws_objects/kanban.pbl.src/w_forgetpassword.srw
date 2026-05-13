$PBExportHeader$w_forgetpassword.srw
forward
global type w_forgetpassword from window
end type
type sle_confirmpassword from singlelineedit within w_forgetpassword
end type
type st_4 from statictext within w_forgetpassword
end type
type st_3 from statictext within w_forgetpassword
end type
type pb_1 from picturebutton within w_forgetpassword
end type
type sle_newpassword from singlelineedit within w_forgetpassword
end type
type sle_email from singlelineedit within w_forgetpassword
end type
type st_2 from statictext within w_forgetpassword
end type
type st_1 from statictext within w_forgetpassword
end type
end forward

global type w_forgetpassword from window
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
sle_confirmpassword sle_confirmpassword
st_4 st_4
st_3 st_3
pb_1 pb_1
sle_newpassword sle_newpassword
sle_email sle_email
st_2 st_2
st_1 st_1
end type
global w_forgetpassword w_forgetpassword

on w_forgetpassword.create
this.sle_confirmpassword=create sle_confirmpassword
this.st_4=create st_4
this.st_3=create st_3
this.pb_1=create pb_1
this.sle_newpassword=create sle_newpassword
this.sle_email=create sle_email
this.st_2=create st_2
this.st_1=create st_1
this.Control[]={this.sle_confirmpassword,&
this.st_4,&
this.st_3,&
this.pb_1,&
this.sle_newpassword,&
this.sle_email,&
this.st_2,&
this.st_1}
end on

on w_forgetpassword.destroy
destroy(this.sle_confirmpassword)
destroy(this.st_4)
destroy(this.st_3)
destroy(this.pb_1)
destroy(this.sle_newpassword)
destroy(this.sle_email)
destroy(this.st_2)
destroy(this.st_1)
end on

type sle_confirmpassword from singlelineedit within w_forgetpassword
integer x = 229
integer y = 860
integer width = 864
integer height = 108
integer taborder = 40
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type st_4 from statictext within w_forgetpassword
integer x = 219
integer y = 744
integer width = 640
integer height = 84
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 553648127
string text = "Confirm Password:"
alignment alignment = right!
boolean focusrectangle = false
end type

type st_3 from statictext within w_forgetpassword
integer x = 631
integer y = 24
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

type pb_1 from picturebutton within w_forgetpassword
integer x = 1157
integer y = 840
integer width = 617
integer height = 136
integer taborder = 30
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
string text = "Reset Password"
boolean originalsize = true
vtextalign vtextalign = vcenter!
end type

event clicked;string  ls_email, ls_newpass, ls_confirmpass
integer li_count

ls_email       = Trim(sle_email.Text)
ls_newpass     = Trim(sle_newpassword.Text)
ls_confirmpass = Trim(sle_confirmpassword.Text)

IF ls_email = "" OR ls_newpass = "" OR ls_confirmpass = "" THEN
    MessageBox("Reset Password", "All fields are required.")
    RETURN
END IF

IF ls_newpass <> ls_confirmpass THEN
    MessageBox("Reset Password", "Passwords do not match.")
    RETURN
END IF

SELECT COUNT(*)
INTO :li_count
FROM kanban_user
WHERE email = :ls_email
AND is_active = 1;

IF li_count = 0 THEN
    MessageBox("Reset Password", "Email not found or inactive user.")
    RETURN
END IF

UPDATE kanban_user
SET user_password = :ls_newpass
WHERE email = :ls_email;

COMMIT;

MessageBox("Success", "Password reset successfully.")


sle_email.Text = ""
sle_newpassword.Text = ""
sle_confirmpassword.Text = ""

Open(w_login)
Close(w_forgetpassword)

end event

type sle_newpassword from singlelineedit within w_forgetpassword
integer x = 229
integer y = 596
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
borderstyle borderstyle = stylelowered!
end type

type sle_email from singlelineedit within w_forgetpassword
integer x = 224
integer y = 340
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

type st_2 from statictext within w_forgetpassword
integer x = 219
integer y = 496
integer width = 521
integer height = 84
integer textsize = -12
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Segoe UI Semibold"
long textcolor = 33554432
long backcolor = 553648127
string text = "New Password:"
alignment alignment = right!
boolean focusrectangle = false
end type

type st_1 from statictext within w_forgetpassword
integer x = 215
integer y = 236
integer width = 343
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

