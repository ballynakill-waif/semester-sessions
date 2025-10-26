# semester-sessions
Semester Sessions is a vim-plugin that gives you access to vimscript functions that
calculate the weeks since the start of a semester and give you a header 
that corresponds to that date, so that you can keep your vimwiki notes
organized.

## Installation

use your prefered vim package manager. Mine is vim-plug.

Using vim-plug put:

```
Plug 'ballynakill-waif/semester_sessions'

```
Alongside your other vim plugins.


## Functions

script comes with two functions (1.), for classes that occur once a week and (2.), for those that run twice
a week.

They can be accessed by running

```
ConcordiaDoubleSession 
ConcordiaSingleSession 
```
or 

```
call semester_sessions#DoubleSessionClass()
call semester_sessions#SingleSessionClass()
```
'README'
