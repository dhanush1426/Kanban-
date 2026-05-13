$PBExportHeader$w_backlog_new.srw
forward
global type w_backlog_new from window
end type
type dw_1 from datawindow within w_backlog_new
end type
end forward

global type w_backlog_new from window
integer width = 2231
integer height = 2652
boolean titlebar = true
string title = "Screen -New Backlog"
boolean controlmenu = true
windowtype windowtype = response!
long backcolor = 67108864
string icon = "AppIcon!"
boolean center = true
dw_1 dw_1
end type
global w_backlog_new w_backlog_new

type variables
integer il_newrow
end variables

on w_backlog_new.create
this.dw_1=create dw_1
this.Control[]={this.dw_1}
end on

on w_backlog_new.destroy
destroy(this.dw_1)
end on

event open;dw_1.SetTransObject(SQLCA)
dw_1.Reset()

long ll_row
ll_row = dw_1.InsertRow(0)

// Optional defaults
dw_1.SetItem(ll_row, "status_id", 1)   // Backlog
dw_1.SetItem(ll_row, "created_on", DateTime(Today(), Now()))
dw_1.ScrollToRow(ll_row)
dw_1.AcceptText()

end event

event close;w_backlog.dw_1.retrieve()
end event

type dw_1 from datawindow within w_backlog_new
integer x = 14
integer width = 2194
integer height = 2560
integer taborder = 10
string title = "none"
string dataobject = "d_kanban_backlog_new"
boolean border = false
boolean livescroll = true
end type

event buttonclicked;string ls_title, ls_priority

CHOOSE CASE dwo.Name

CASE "b_close"
   dw_1.Reset()
   Close(w_backlog_new)

CASE "b_save"

   dw_1.AcceptText()


   ls_title    = dw_1.GetItemString(1, "title")
   ls_priority = dw_1.GetItemString(1, "priority")


   IF IsNull(ls_title) OR Trim(ls_title) = "" THEN
      MessageBox("Validation Error", "Title is required")
      dw_1.SetRow(1)
      dw_1.SetColumn("title")
      RETURN
   END IF

   IF IsNull(ls_priority) OR Trim(ls_priority) = "" THEN
      MessageBox("Validation Error", "Priority is required")
      dw_1.SetRow(1)
      dw_1.SetColumn("priority")
      RETURN
   END IF


   IF dw_1.Update() = 1 THEN
      COMMIT USING SQLCA;
      MessageBox("Success", "Backlog created successfully")
      Close(w_backlog_new)
   ELSE
      ROLLBACK USING SQLCA;
      MessageBox("Error", "Failed to save backlog")
   END IF

END CHOOSE

end event

