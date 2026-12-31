#!/bin/bash
set -e

echo -----
mkdir -p $TMP/a $TMP/a/b
touch $TMP/a/x.py $TMP/a/b/y.py
ls $TMP/a | sort
ls $TMP/a/b | sort

# TODO
echo -----
touch $TMP/y.py
ls $TMP | sort

# Recursive copy to a directory that doesn't exist. The source directory will
# be copied to the destination (i.e. bX will the same as a).
echo -----
cp -r $TMP/a $TMP/b1
cp -r $TMP/a/ $TMP/b2
cp -r $TMP/a $TMP/b3/
cp -r $TMP/a/ $TMP/b4/

# Recursive copy to a directory that does exist. The source directory will be
# copied into the destination (i.e. bX will contain a copy of a).
echo -----
mkdir $TMP/c{1,2,3,4}
cp -r $TMP/a $TMP/c1
cp -r $TMP/a/ $TMP/c2
cp -r $TMP/a $TMP/c3/
cp -r $TMP/a/ $TMP/c4/

echo -----
find $TMP | sort

# Recursive copy of flat (no subdirectories) and empty directories to a
# destination that doesn't exist.
echo -----
mkdir $TMP/flat $TMP/empty
touch $TMP/flat/f.py
cp -r $TMP/flat $TMP/flat_dst
cp -r $TMP/empty $TMP/empty_dst
find $TMP/flat_dst $TMP/empty_dst | sort

echo -----
rm -rf $TMP/b{1,2,3,4} $TMP/c{1,2,3,4} $TMP/flat $TMP/empty $TMP/flat_dst $TMP/empty_dst



# Now replicate the same thing using `mpremote cp`.

# Recursive copy to a directory that doesn't exist. The source directory will
# be copied to the destination (i.e. bX will the same as a).
echo -----
$MPREMOTE cp --no-verbose -r $TMP/a $TMP/b1
$MPREMOTE cp --no-verbose -r $TMP/a/ $TMP/b2
$MPREMOTE cp --no-verbose -r $TMP/a $TMP/b3/
$MPREMOTE cp --no-verbose -r $TMP/a/ $TMP/b4/

# Recursive copy to a directory that does exist. The source directory will be
# copied into the destination (i.e. bX will contain a copy of a).
echo -----
mkdir $TMP/c{1,2,3,4}
$MPREMOTE cp --no-verbose -r $TMP/a $TMP/c1
$MPREMOTE cp --no-verbose -r $TMP/a/ $TMP/c2
$MPREMOTE cp --no-verbose -r $TMP/a $TMP/c3/
$MPREMOTE cp --no-verbose -r $TMP/a/ $TMP/c4/

echo -----
find $TMP | sort

# Recursive copy of flat (no subdirectories) and empty directories to a
# destination that doesn't exist.
echo -----
mkdir $TMP/flat $TMP/empty
touch $TMP/flat/f.py
$MPREMOTE cp --no-verbose -r $TMP/flat $TMP/flat_dst
$MPREMOTE cp --no-verbose -r $TMP/empty $TMP/empty_dst
find $TMP/flat_dst $TMP/empty_dst | sort
