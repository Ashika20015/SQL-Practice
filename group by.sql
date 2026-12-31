##agreggate function
#That perform calculation on a set of rows or we can say that set of data values and return a 
#summarize row/value (single output).


#Group by-----group by is a clause that combines rows that have identical / same values in a 
#specific column into a summarize row. It is mostly used with aggregate functions like sum,
#max,min,average,count.


##syntax;
#select columnlist from tablename
#where search condititon
#group by columnname
#order by columnname {asc/desc}
#limit;


#order of execution---------
##from--->where----->group by--->select--->distinct---->order by---->limit

##Exception in mysql
#column aliasing work in group by clause