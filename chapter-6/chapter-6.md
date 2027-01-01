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

## problem 6.3

Estimate the average time (in ms) to access a sector on the following disk:
Parameter Value
Rotational rate 12,000 RPM
Tavg seek 5ms
Average number of sectors/track 300

Tavg rotation = 1/2 * Tmax rotation
      1/2 * (60/12000 RPM) * 1000ms/sec

Tavg rotation = 2.5ms

Tavg transfer = 60/12000 RPM * 1/300 sectors/track * 1000 ms/sec

Tavg transfer = 0.016

T access = Tavg seek + Tavg rotation + Tavg transfer

T access = 5 + 2.5 + 0.016

T access = 7.516 ms

## problem 6.4

Suppose thata1MBfileconsisting of 512-byte logical blocks is stored on a disk
drive with the following characteristics:

Parameter Value
Rotational rate 13,000 RPM
avg seek 6ms
Average number of sectors/track 5,000
surfaces 4
sector size 512 bytes


For each case below, suppose that a program reads the logical blocks of the
file sequentially, one after the other, and that the time to position the head over
the first block is Tavg seek + Tavg rotation.

Tavg seek = 6ms

Tavg rotation = 1/2 * (60/13000) * 1000

Tavg rotation = 2.3

Tavg transfer = (60/13000) * 1000 * 1/5000

Tavg transfer = 0,00092

There is 10000 blocks

2 rotations since 10000 / 5000 = 2


A. Best case: Estimate the optimal time (in ms) required to read the file given
the best possible mapping of logical blocks to disk sectors (i.e., sequential).

Tavg seek + Tavg rotation + 2 * Tmax rotation

6 + 2.3 + 9.22 = 17.52ms

B) Random case: Estimate the time (in ms) required to read the file if blocks
are mapped randomly to disk sectors.

blocks (Tavg seek + Tavg rotation)

10 000 * (6 + 2.3) = 83ms

## problem 6.5

As we have seen, a potential drawback of SSDs is that the underlying flash memory
can wear out. For example, for the SSD in Figure 6.14, Intel guarantees about
128 petabytes (128 × 10^15 bytes) of writes before the drive wears out. Given
this assumption, estimate the lifetime (in years) of this SSD for the following
workloads:

A) Worst case for sequential writes: The SSD is written to continuously at a rate
of 470 MB/s (the average sequential write throughput of the device).

272340426 s
4539007 min
75650 h
3152 days
9 years

B) Worst case for random writes: The SSD is written to continuously at a rate
of 303 MB/s (the average random write throughput of the device).

422442244 s
7040704 min
117345 h
4889 days
13 years


C) Average case: The SSD is written to at a rate of 20 GB/day (the average
daily write rate assumed by some computer manufacturers in their mobile
computer workload simulations).

6 400 000 days

17,5 years

## problem 6.6

Using the data from the years 2005 to 2015 in Figure 6.15(c), estimate the year
when you will be able to buy a petabyte (10 ^15 bytes) of rotating disk storage for
$200. Assume actual dollars (no inflation).

Around 2027.

## problem 6.7

Permute the loops in the following function so that it scans the three-dimensional
array a with a stride-1 reference pattern.
```c
 int productarray3d(int a[N][N][N])
 {
  int i, j, k, product = 1;

 for (j = N-1; j >= 0; j--) {
   for (k = N-1; k >= 0; k--) {
    for (i = N-1; i >= 0; i--) {
        product *= a[j][k][i];
     }
    }
  }
 return product;
 }

```

## problem 6.8

The three functions in Figure 6.20 perform the same operation with varying de-
grees of spatial locality. Rank-order the functions with respect to the spatial local-
ity enjoyed by each. Explain how you arrived at your ranking.

clear 1 wins because since it access every vel before starting to access acc it has the best spatial locality

clear 2 wins over clear 3 because it access every array element in order but it perform worst than clear 1 because it access vel[0] then acc[0] , vel[1] then acc[1], vel[2] then acc[2] which is worst in spatial locality than acceding the 3 vel element first then the 3 acc element
