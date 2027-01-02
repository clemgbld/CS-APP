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

## problem 6.9

The following table gives the parameters for a number of different caches. For
each cache, determine the number of cache sets (S), tag bits (t), set index bits (s),
and block offset bits (b).

Cache               m       C     B     E     S     t     s   b
1.                  32    1,024   4     1    256    22    8   2
2.                  32    1,024   8     4    32     24    5   3
3.                  32    1,024   32    32    1     27    0   5

## problem 6.10

In the previous dotprod example, what fraction of the total references to x and y
will be hits once we have padded array x?


For both x and y once the array is padded it will hit the catch 6 times out of 8 which is 3/4.

## problem 6.11

Imagine a hypothetical cache that uses the high-order s bits of an address as the
set index. For such a cache, contiguous chunks of memory blocks are mapped to
the same cache set.
A) How many blocks are in each of these contiguous array chunks?

2^ t

B) Consider the following code that runs on a system with a cache of the form
(S,E,B,m)= (512, 1, 32, 32):

```c
int array[4096];
for (i = 0; i < 4096; i++)
sum += array[i];

```
What is the maximum number of array blocks that are stored in the cache
at any point in time?

4096 * 4 / 32 = 512 blocks so only 1 block at a time.

## problem 6.12

The problems that follow will help reinforce your understanding of how caches
work. Assume the following:
The memory is byte addressable.
Memory accesses are to 1-byte words (not to 4-byte words).
Addresses are 13 bits wide.
The cache is two-way set associative (E= 2), with a 4-byte block size (B= 4)
and eight sets (S= 8).
The contents of the cache are as follows, with all numbers given in hexadecimal
notation.

2-way set associative cache
                                Line 0                                                              Line 1
Set index  Tag        Valid       Byte 0    Byte 1      Byte 2    Byte 3      Tag     Valid     Byte 0    Byte 1    Byte 2    Byte 3
0          09           1         86          30          3F        10         0        0         —         —         —          —
1          45           1         60          4F          E0        23         38       1         00        BC        0B         37
2          EB           0         —           —           —         —          0B       0         —         —         —          —
3          06           0         —           —           —         —          32       1         12        08        7B         AD
4          C7           1         06          78          07        C5         05       1         40        67        C2         3B
5          71           1         0B          DE          18        4B         6E       0         —         —         —           —
6          91           1         A0          B7          26        2D         F0       0         —         —         —           —
7          46           0         —           —           —         —          DE       1         12        C0        8           37

The following figure shows the format of an address (1 bit per box). Indicate
(by labeling the diagram) the fields that would be used to determine the following:

CO. The cache block offset

CI. The cache set index

CT. The cache tag

CT CT CT CT CT CT CT CT CI CI CI C0 C0
