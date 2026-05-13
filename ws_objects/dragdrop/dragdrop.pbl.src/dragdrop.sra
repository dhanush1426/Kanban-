$PBExportHeader$dragdrop.sra
$PBExportComments$Generated Application Object
forward
global type dragdrop from application
end type
global transaction sqlca
global dynamicdescriptionarea sqlda
global dynamicstagingarea sqlsa
global error error
global message message
end forward

global type dragdrop from application
string appname = "dragdrop"
integer highdpimode = 0
string appruntimeversion = "25.0.0.3726"
end type
global dragdrop dragdrop

on dragdrop.create
appname="dragdrop"
message=create message
sqlca=create transaction
sqlda=create dynamicdescriptionarea
sqlsa=create dynamicstagingarea
error=create error
end on

on dragdrop.destroy
destroy(sqlca)
destroy(sqlda)
destroy(sqlsa)
destroy(error)
destroy(message)
end on

event open;OPEN(w_dragrows_example)
end event

