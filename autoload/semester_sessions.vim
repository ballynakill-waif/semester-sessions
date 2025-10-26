python3 << EOF

from datetime import datetime, timedelta

def weeks_between(start_date, end_date):
    # Ensure both dates are of type datetime
    start_date = datetime.strptime(start_date, '%Y-%m-%d') if isinstance(start_date, 
str) else start_date
    end_date = datetime.strptime(end_date, '%Y-%m-%d') if isinstance(end_date, str) else end_date
    
    # Calculate the difference between the two dates
    delta = end_date - start_date
    
    # Convert the difference into weeks (each week has 7 days)
    num_weeks = delta.days // 7
    
    return num_weeks
def double_session_counter(x):
    ''' x is num of weeks
    '''
    wkkeys =  {wk + 1: sess for wk, sess in enumerate(range(1, x*2, 2), 1)}
    #if datetime.now().weekday() + 1 > 3:
    #    return "week ", x, "session ", wkkeys[x] + 1
    return wkkeys
def get_session_and_week(week, sess_key):
    ''' week is the number of the current week since the start of the semester
        sess_key is dictionary of weeks and their first session given each week has two sessions
    '''
    if datetime.now().weekday() + 1 >= 4:
        return "# Week ", week, ", Session ", sess_key[week] + 1
    else:
        return "# Week ", week, ", Session ", sess_key[week] + 1
# Example usage:
#
def use_code():
	start_date = '2025-09-01'
	end_date = datetime.strftime(datetime.now(), '%Y-%m-%d')
	num_weeks = weeks_between(start_date, end_date)
	print(f"Number of weeks between {start_date} and {end_date}: {num_weeks}")
	sesskeys = double_session_counter(num_weeks)


	coded_string = ''
	for x in get_session_and_week(num_weeks, sesskeys):
		coded_string += str(x)
	vim.current.buffer.append(coded_string)
	return(coded_string)
def single_session():
	""" retrieves session number for classes that only have one lecture a week
	"""
	start_date = '2025-09-01'
	end_date = datetime.strftime(datetime.now(), '%Y-%m-%d')
	num_weeks = weeks_between(start_date, end_date)
	coded_string = "# Week " + str(num_weeks) + " Session " + str(num_weeks)


	vim.current.buffer.append(coded_string)
	return(coded_string)
EOF


" Calls the Python 3 function.
function! semester_sessions#DoubleSessionClass()
	" this is for classes that have two sessions a week

    python3 use_code()
endfunction
function! semester_sessions#SingleSessionClass()
	" this is for classes that have two sessions a week

    python3 single_session()
endfunction
