/// How many single-use key packages a phone keeps on the server.
const keyPackageTarget = 20;

/// Below this the phone tops up to [keyPackageTarget].
const keyPackageLowMark = 5;

/// How many to make when the server still holds [remaining].
int keyPackagesToAdd(int remaining) {
  return remaining < keyPackageLowMark ? keyPackageTarget - remaining : 0;
}
