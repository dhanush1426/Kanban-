$PBExportHeader$w_dragrows_example.srw
forward
global type w_dragrows_example from window
end type
type st_1 from statictext within w_dragrows_example
end type
type cb_1 from commandbutton within w_dragrows_example
end type
type dw_1 from datawindow within w_dragrows_example
end type
end forward

global type w_dragrows_example from window
integer width = 2656
integer height = 1600
boolean titlebar = true
string title = "Row Dragging Example"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
long backcolor = 67108864
string icon = "AppIcon!"
boolean center = true
event we_description ( )
st_1 st_1
cb_1 cb_1
dw_1 dw_1
end type
global w_dragrows_example w_dragrows_example

type variables
boolean ib_drag, ib_mouse_down
long il_dragged_row, il_mouse_down_y, il_mouse_down_x
string is_data
end variables

event we_description();/* Row Dragging Business Rules 
Green rows are the master rows.  They can have Yellow, Orange, or Red rows associated with them.  
Orange Rows are always associated with a Yellow Row and cannot be moved to a different Yellow.  
Red Rows are always placed after any Yellow/Orange rows.

A dragged row is placed above (before) it's target row
*/
end event

on w_dragrows_example.create
this.st_1=create st_1
this.cb_1=create cb_1
this.dw_1=create dw_1
this.Control[]={this.st_1,&
this.cb_1,&
this.dw_1}
end on

on w_dragrows_example.destroy
destroy(this.st_1)
destroy(this.cb_1)
destroy(this.dw_1)
end on

event open;// get the external data to restore if desired
is_data = dw_1.object.datawindow.data
end event

type st_1 from statictext within w_dragrows_example
integer x = 64
integer y = 1376
integer width = 558
integer height = 84
integer textsize = -8
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Verdana"
long textcolor = 33554432
long backcolor = 67108864
string text = "Click and Drag Rows"
boolean focusrectangle = false
end type

type cb_1 from commandbutton within w_dragrows_example
integer x = 2062
integer y = 1372
integer width = 361
integer height = 96
integer taborder = 20
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Reset"
end type

event clicked;dw_1.setredraw( FALSE)
dw_1.reset()
dw_1.importstring( is_data)
dw_1.setredraw( TRUE)
end event

type dw_1 from datawindow within w_dragrows_example
event ue_lbuttonup pbm_dwnlbuttonup
event ue_dwnmousemove pbm_dwnmousemove
integer x = 78
integer y = 64
integer width = 2523
integer height = 1316
integer taborder = 10
string dragicon = "DataWindow5!"
string title = "none"
string dataobject = "d_dragdrop_rows_example"
boolean vscrollbar = true
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

event ue_lbuttonup;long l_i
ib_Mouse_Down = False
IF ib_drag THEN
	ib_drag = False
	This.Drag(End!)
END IF

FOR l_i = 1 TO this.RowCount() 
	this.SetItem(l_i, "row_drag", " ")
NEXT
end event

event ue_dwnmousemove;IF ib_drag THEN
	IF ib_mouse_down THEN
		IF (Abs(PointerX() - il_mouse_down_x) > 50) OR (Abs(PointerY() - il_mouse_down_y) > 50) OR (PointerX() = 0) OR (PointerY() = 0) THEN
			Drag(Begin!)
		END IF
	END IF
END IF
end event

event dragwithin;// scroll the datawindow if not all row fit
long l_i, ll_firstrow, ll_lastrow

ll_firstrow = long(this.Object.DataWindow.FirstRowOnPage)
ll_lastrow = long(this.Object.DataWindow.LastRowOnPage)

IF (row = ll_firstrow OR row = ll_firstrow + 1) AND ll_firstrow > 1 THEN
	this.scrollpriorrow( )
ELSEIF (row = ll_lastrow OR row = ll_lastrow - 1) AND ll_lastrow < this.rowcount( ) THEN
	this.scrollnextrow( )
END IF

// set the visual indicator for the drop location

FOR l_i = 1 TO this.RowCount()
	this.SetItem(l_i, "row_drag", " ")
NEXT
// set up for visual indicators
IF il_dragged_row > Row THEN
	this.SetItem(Row, "row_drag", "T")
	IF Row <> 1 THEN
		this.SetItem(Row - 1, "row_drag", "B")
	END IF
ELSE
	this.SetItem(Row, "row_drag", "B")
	IF Row <> this.RowCount() THEN
		this.SetItem(Row + 1, "row_drag", "T")
	END IF
END IF
end event

event clicked;this.selectrow(0, FALSE) 
this.selectrow(row, TRUE) 
ib_drag = (row > 0)
il_dragged_row = row
IF ib_drag THEN
	ib_mouse_down = TRUE
	il_mouse_down_x = xpos
	il_mouse_down_y = ypos
ELSE
	ib_mouse_down = FALSE
END IF
end event

event dragdrop;// Parent rows are the Parents
// Child_1 rows are Child Type 1 and are always just after the Parent
// Grandchild rows are Grandchildren and are always associated with Child Type 1 records
// Child_2 rows are Child Type 2 records and are always after Child Type 1 and any associated Grandchildren

long ll_row, ll_rowcount, ll_dragrows
long ll_new_row, ll_prev_row, ll_i, ll_parent_row
long ll_diagrow, ll_child1_row, ll_child2_row, ll_original_parent, ll_new_parent, ll_find_row
long ll_start_child1, ll_end_child1
string ls_rowtype, ls_dest_rowtype
string ls_find


CHOOSE CASE source
	CASE dw_1
		ll_row = getselectedrow(0) // should be same as il_dragged_row
		IF ll_row = 0 THEN RETURN
		IF ll_row = row THEN RETURN
		ls_rowtype = getitemstring( ll_row, 'row_type')
		IF row > 0 THEN
			ls_dest_rowtype = getitemstring(row, 'row_type')
		ELSE
			ls_dest_rowtype = getitemstring(this.rowcount(), 'row_type')
		END IF
		CHOOSE CASE ls_rowtype // what is being dragged
			CASE 'Parent'
				ll_original_parent = this.object.row_group_id[ll_row]
				IF row = 0 THEN
					ll_new_parent = this.object.row_group_id[this.rowcount()]
				ELSE
					ll_new_parent = this.object.row_group_id[row]					
				END IF
				IF ll_new_parent = ll_original_parent THEN RETURN // not moving since it's been dragged onto itself
				// get the range of rows which will move
				IF ll_row = this.rowcount() THEN // Parent at end of list
					ll_dragrows = ll_row
				ELSE
					// get all the other stuff under this Parent
					ls_find = "row_type = 'Parent'"
					ll_dragrows = this.find(ls_find, ll_row + 1, this.rowcount() + 1) // find the next Parent
					IF ll_dragrows = 0 THEN // dragged green was last on the list
						ll_dragrows = this.rowcount( ) // get all rows under the Parent					
					ELSE
						ll_dragrows = ll_dragrows - 1
					END IF
				END IF
				// find the row of the next Parent before which the dragged items will be placed.
				CHOOSE CASE ls_dest_rowtype
					CASE 'Parent'
						ll_prev_row = row
					CASE 'Child_1', 'Grandchild','Child_2'
						ls_find = "row_type = 'Parent'" // next Parent
						ll_find_row = this.find( ls_find, row, this.rowcount() + 1 ) 
						IF ll_find_row = 0 THEN 
							ll_prev_row = this.rowcount() + 1 // put at end of list
						ELSE
							ll_prev_row = ll_find_row // move to before the next Parent after the row dropped on
						END IF
				END CHOOSE
				// move rows to new position in list
				rowsmove( ll_row, ll_dragrows, Primary!, THIS, ll_prev_row , Primary!)
				
			CASE 'Child_1'
				// Child_1s can be associated with any Parent - if you move one, however, you must also move any bound Grandchilds
				// get all the Grandchilds under this Child_1
				IF ll_row = this.rowcount() THEN // Child_1 at end of list
					ll_dragrows = ll_row
					IF ll_dragrows = 2 THEN RETURN
				ELSE
					// get all the Grandchilds under this Child_1
					// search for next Child_1 or a Child_2 on the Parent
					// starting Child_1 is the selected row
					// get last row of Grandchilds for this Child_1					
					FOR ll_i = ll_row TO this.rowcount()
						IF ll_i = ll_row THEN
							ll_end_child1 = ll_i	
						ELSE
							IF this.object.row_type[ll_i] = 'Grandchild' THEN
								ll_end_child1 = ll_i
							ELSE
								// Grandchilds are sequential so any other row_type indicates the end
								EXIT
							END IF
						END IF
					NEXT
					IF ll_end_child1 > ll_row OR ll_end_child1 = ll_row THEN
						ll_dragrows = ll_end_child1
					END IF
					// now the rows to move are from ll_row to ll_dragrows
					// need to check if we are staying within the same Parent or not
					// now get row of Child_1
					ll_original_parent = getitemnumber(ll_row,'row_group_id')
					IF row > 0 THEN
						ll_new_parent = getitemnumber(row,'row_group_id')
						CHOOSE CASE ls_dest_rowtype
							CASE 'Child_1'
								// 
								// ok to move row since 'target' is a Child_1
								IF ll_new_parent <> ll_original_parent THEN
									FOR ll_i = ll_row to ll_dragrows
										this.object.row_group_id[ll_i] = ll_new_parent
									NEXT
								END IF
								ll_prev_row = row
							CASE 'Grandchild'
								// Grandchilds always bound to an Child_1
								ls_find = "row_type = 'Child_1'"
								ll_prev_row = this.find( ls_find, row, 1) // search up list to Child_1 this Grandchild is bound to
								// Grandchild row has same Parent id as it's Child_1					
								IF ll_new_parent <> ll_original_parent THEN
									FOR ll_i = ll_row to ll_dragrows
										this.object.row_group_id[ll_i] = ll_new_parent
									NEXT
								END IF
							CASE 'Child_2'
								// Child_2s are after the last Child_1/Grandchild grouping
								// search up list to find last Child_2 for the target's Parent
								FOR ll_i = row TO 1 STEP -1
									IF this.object.row_type[ll_i] <> 'Child_2' THEN
										ll_prev_row = ll_i + 1 // row number of the last Child_2 bound to the Parent of the target row
										EXIT
									END IF
								NEXT
								// Child_2 row has same Parent id as the Child_1					
								IF ll_new_parent <> ll_original_parent THEN
									FOR ll_i = ll_row to ll_dragrows
										this.object.row_group_id[ll_i] = ll_new_parent
									NEXT
								END IF
								
							CASE 'Parent'
								// Parent is at start of a group. put dragged Child_1/Grandchild group right after the Parent (seq_no = 1)
								IF row = 1 THEN
									ll_prev_row = 2
									IF ll_new_parent <> ll_original_parent THEN
										FOR ll_i = ll_row to ll_dragrows
											this.object.row_group_id[ll_i] = ll_new_parent
										NEXT
									END IF
								ELSE
									//put as first Child_1
									ls_find = "row_type = 'Child_1'"
									ll_child1_row = this.find( ls_find, row + 1, this.rowcount() + 1) // search down list to Child_1
									ls_find = "row_type = 'Child_2'"
									ll_child2_row = this.find( ls_find, row + 1, this.rowcount() + 1)
									ls_find = "row_type = 'Parent'"
									ll_parent_row = this.find( ls_find, row + 1, this.rowcount() + 1)
									IF row + 1 = ll_parent_row THEN ll_prev_row = ll_parent_row // next item was another Parent
									IF row + 1 = ll_child2_row THEN ll_prev_row = ll_child2_row // next item was an Child_2
									IF row + 1 = ll_child1_row THEN ll_prev_row = ll_child1_row // next item was an Child_1
									IF ll_prev_row = 0 THEN ll_prev_row = row + 1 // no next item so adding to end of list
									// Grandchild row has same Parent id as it's Child_1					
									IF ll_new_parent <> ll_original_parent THEN
										FOR ll_i = ll_row to ll_dragrows
											this.object.row_group_id[ll_i] = ll_new_parent
										NEXT
									END IF
								END IF
						END CHOOSE	
					ELSE
						//put as first Child_1
						ls_find = "row_type = 'Child_1'"
						ll_child1_row = this.find( ls_find, this.rowcount(), 1 ) // search up list to Child_1
						ls_find = "row_type = 'Child_2'"
						ll_child2_row = this.find( ls_find, this.rowcount(), 1 )
						ls_find = "row_type = 'Parent'"
						ll_parent_row = this.find( ls_find, this.rowcount(),  1)
						IF this.rowcount() = ll_parent_row THEN ll_prev_row = ll_parent_row + 1 // next item was another Parent						
						IF this.rowcount() = ll_child2_row THEN 
							// search upwards to find first Child_2
							DO UNTIL ll_child2_row = 0
								IF this.object.row_type[ll_child2_row - 1] = 'Child_2' THEN
									ll_child2_row --
								ELSE
									EXIT // next row up is not a Child_2 which means we have found the first one for the Parent
								END IF
							LOOP
							ll_prev_row = ll_child2_row 
						END IF
						IF this.rowcount() = ll_child1_row THEN 
							ll_prev_row = ll_child1_row + 1 // next item was an Child_1
						ELSEIF ll_prev_row = 0 THEN
							ls_find = "row_type = 'Grandchild'" // last Child_1 has associated Grandchilds
							ll_find_row = this.find( ls_find, this.rowcount(), ll_child1_row ) // search up list to Child_1
							IF this.rowcount() = ll_find_row THEN ll_prev_row = ll_find_row + 1
						END IF
						IF ll_prev_row = 0 THEN ll_prev_row = row + 1 // no next item so adding to end of list
						
					END IF
				END IF
				// move the rows
				rowsmove( ll_row, ll_dragrows, Primary!, THIS, ll_prev_row , Primary!)
			CASE 'Grandchild'
				// Grandchilds are bound to a Child_1 - they cannot be moved to other Child_1s from this window
		
				// can only drag within the same Child_1
				ll_dragrows = ll_row
				// need to check if we are staying within the same Parent or not
				// now get row of Child_1
				ls_find = "row_type = 'Child_1'"
				ll_start_child1 = this.find(ls_find, ll_row, 1) // search up to get the Child_1 the Grandchild is bound to
				// get last row of Grandchilds for this Child_1					
				FOR ll_i = ll_row TO this.rowcount()
					IF this.object.row_type[ll_i] = 'Grandchild' THEN // change in row_type indicates an end to the group
						ll_end_child1 = ll_i
					ELSE
						EXIT
					END IF
				NEXT
				IF ll_start_child1 + 1 = ll_end_child1 THEN RETURN 
				// can only drag within same Child_1
				IF row > ll_end_child1 OR row < ll_start_child1 THEN RETURN
				IF row = ll_start_child1 THEN
					ll_prev_row = ll_start_child1 + 1
				ELSE
					ll_prev_row = row
				END IF
				rowsmove( ll_row, ll_dragrows, Primary!, THIS, ll_prev_row , Primary!)
				
			CASE 'Child_2'
					// Child_2 rows are always at the end under their corresponding Parent (after any Child_1s and Grandchilds)
					ll_dragrows = ll_row // only one row is moved
					ll_original_parent = getitemnumber(ll_row,'row_group_id')
					IF row > 0 THEN
						ll_new_parent = getitemnumber(row,'row_group_id')
						CHOOSE CASE ls_dest_rowtype // what kind of row item is dropped on
							CASE 'Child_1','Grandchild','Parent'
								// Child_2s are last after all Child_1/Grandchild groups
								ll_child1_row = row

								DO UNTIL ll_child2_row > 0
									ll_child1_row ++ // looking at next line
									IF ll_child1_row >= this.rowcount() THEN ll_child2_row = this.rowcount() + 1 // nothing after this row so add to end
									IF this.object.row_group_id[ll_child1_row] <> ll_new_parent THEN ll_child2_row = ll_child1_row// last item on list for this Parent
									IF this.object.row_type[ll_child1_row] = 'Child_2' THEN ll_child2_row = ll_child1_row // item is an Child_2, put this one in front
								LOOP
								ll_prev_row = ll_child2_row
							CASE 'Child_2'
								ll_prev_row = row
						END CHOOSE
					ELSE
						ll_prev_row = this.rowcount() + 1 // end of entire list
						 ll_new_parent = this.object.row_group_id[this.rowcount()]
					END IF
					IF ll_original_parent <> ll_new_parent THEN
						// set new Parent id on row
						this.object.row_group_id[ll_row] = ll_new_parent
					END IF
					rowsmove( ll_row, ll_dragrows, Primary!, THIS, ll_prev_row , Primary!)

		END CHOOSE // rowtype being dragged
		// renumber
		FOR ll_i = 1 to Rowcount()
			THIS.object.row_new[ll_i] = ll_i
		NEXT
		ll_row = getselectedrow(0)
		this.scrolltorow(ll_row)
END CHOOSE // drag source
end event

event dragleave;this.SetRedraw(FALSE)
this.Modify("DataWindow.Color='536870912'") // default
this.SetRedraw(TRUE)

end event

