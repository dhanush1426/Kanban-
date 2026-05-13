$PBExportHeader$nvo_kanban_mail.sru
forward
global type nvo_kanban_mail from nonvisualobject
end type
end forward

global type nvo_kanban_mail from nonvisualobject
end type
global nvo_kanban_mail nvo_kanban_mail

type variables
//string  is_host        = "smtp.office365.com"
//integer ii_port        = 587
//string  is_username    = "pb.kanban@optisolbusiness.com"
//string  is_password    = "kanbansmtp"
//boolean ib_enable_tls  = TRUE

//string  is_sender      = "dasappagarisreenivas@optisolbusiness.com"
//string  is_sender_name = "Kanban Task"

string  is_host        = "smtp.office365.com"
integer ii_port        = 587
string  is_username    = "pb.kanban@optisolbusiness.com"
string  is_password    = "hctqvqqkcjjmrpzt"
boolean ib_enable_tls  = TRUE

string  is_sender      = "pb.kanban@optisolbusiness.com"
string  is_sender_name = "Kanban Task"

end variables

forward prototypes
public function boolean sendmail (string as_recipient, string as_subject, string as_body)
end prototypes

public function boolean sendmail (string as_recipient, string as_subject, string as_body);SMTPClient lnv_smtp
integer li_rc

lnv_smtp = CREATE SMTPClient

// SMTP configuration
lnv_smtp.Host      = is_host
lnv_smtp.Port      = ii_port
lnv_smtp.Username  = is_username  
lnv_smtp.Password  = is_password
lnv_smtp.EnableTLS = ib_enable_tls

// Message setup
lnv_smtp.Message.SetSender(is_sender, is_sender_name)
lnv_smtp.Message.AddRecipient(as_recipient)
lnv_smtp.Message.Subject  = as_subject
lnv_smtp.Message.TextBody = as_body

// Send
li_rc = lnv_smtp.Send()

DESTROY lnv_smtp

RETURN (li_rc = 1)

end function

on nvo_kanban_mail.create
call super::create
TriggerEvent( this, "constructor" )
end on

on nvo_kanban_mail.destroy
TriggerEvent( this, "destructor" )
call super::destroy
end on

