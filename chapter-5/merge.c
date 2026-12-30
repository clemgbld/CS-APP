void merge(long src1[], long src2[], long dest[], long n) {
  long i1 = 0;
  long i2 = 0;
  long id = 0;
  while (i1 < n && i2 < n) {
    int is_src_1_less_or_equal = src1[i1] <= src2[i2];
    int is_src_2_less = !is_src_1_less_or_equal;
    dest[id++] = is_src_1_less_or_equal ? src1[i1] : src2[i2];
    i1 += is_src_1_less_or_equal;
    i2 += is_src_2_less;
  }
  while (i1 < n)
    dest[id++] = src1[i1++];
  while (i2 < n)
    dest[id++] = src2[i2++];
}

int main() {}
