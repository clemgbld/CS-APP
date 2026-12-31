# Chapter 6: The memory Hierarchy

## problem 6.1

In the following, let r be the number of rows in a DRAM array, c the number of
columns, br the number of bits needed to address the rows, and bc the number of
bits needed to address the columns. For each of the following DRAMs, determine
the power-of-2 array dimensions that minimize max(br,bc), the maximum number
of bits needed to address the rows or columns of the array.

Organization      r         c     br      bc        max(br,bc)
16 * 1            4         4     2       2             2
16 * 4            4         4     2       2             2
128 * 8           16        8     4       3             4
512 * 4           32        16    5       4             5
1024 * 4          32        32    5       5             5

## problem 6.2

What is the capacity of a disk with 3 platters, 15,000 cylinders, an average of 500
sectors per track, and 1,024 bytes per sector?

Capacity = 1024 bytes/sector * 500 sectors/ track * 15000 tracks/surface * 2 surfaces / platter * 3 platters /disk

Capacity = 46,08 GB
