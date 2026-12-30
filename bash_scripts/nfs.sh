#!/bin/bash

# Functions and aliases for working with the NFS share

### Mount NFS
alias mnfs="sudo mkdir -p $NFS_ROOT ; sudo mount $SERVER_IP:/media/5TB /mnt/nfs ; "
alias mirrors="cd $MIRRORS"

#######################################
# cd to the NFS directory
# Globals:
#   NFS_DIR
# Arguments:
#   None
# Aliases:
#   None
#######################################
nfs() {
 cd $NFS_DIR
}

#######################################
# Copy a file or directory into the mirrors directory on the NFS share
# Globals:
#   MIRRORS
# Arguments:
#   file - The file or directory to copy
#   loc - The subdirectory of the mirrors directory to copy into. Created if missing
# Aliases:
#   stm
#######################################
save_to_mirrors() {
  file=$1
  loc=$2
  mkdir -p $MIRRORS/$loc
  cp -r $file $MIRRORS/$loc
}
alias stm="save_to_mirrors"

#######################################
# Copy a file or directory onto the NFS share
# Globals:
#   NFS_DIR
# Arguments:
#   file - The file or directory to copy
#   loc - The subdirectory of the NFS directory to copy into. Created if missing
# Aliases:
#   stn
#######################################
save_to_nfs() {
  file=$1
  loc=$2
  mkdir -p $NFS_DIR/$loc
  cp -r $file $NFS_DIR/$loc/
}
alias stn="save_to_nfs"

#######################################
# Open a file on the NFS share in Google Chrome
# Globals:
#   NFS_DIR
# Arguments:
#   file - The path of the file, relative to the NFS directory
# Aliases:
#   nopen
#######################################
nfs_open() {
  file=$1
  bopen $NFS_DIR/$file
}
alias nopen="nfs_open"

#######################################
# List the contents of a directory on the NFS share
# Globals:
#   NFS_DIR
# Arguments:
#   path - (Optional) The path to list, relative to the NFS directory
# Aliases:
#   lsnfs
#######################################
nfs_ls() {
  ls -lh $NFS_DIR/$@
}
alias lsnfs="nfs_ls"

#######################################
# Create a symlink to a file on the NFS share
# Globals:
#   NFS_DIR
# Arguments:
#   file - The link target, relative to the NFS directory
#   linkname - The path of the symlink to create
# Aliases:
#   lnnfs
#######################################
nfs_ln() {
  file=$1
  linkname=$2
  ln -s $NFS_DIR/$file $linkname
}
alias lnnfs="nfs_ln"

#######################################
# Create a symlink to a file in the mirrors directory on the NFS share
# Globals:
#   MIRRORS
# Arguments:
#   file - The link target, relative to the mirrors directory
#   linkname - The path of the symlink to create
# Aliases:
#   lnmnfs
#######################################
nfs_mirrors_ln() {
  file=$1
  linkname=$2
  ln -s $MIRRORS/$file $linkname
}
alias lnmnfs="nfs_mirrors_ln"

#######################################
# Create a gzipped tarball of a directory on the NFS share in a new temporary
# directory, and print the path of the tarball
# Globals:
#   NFS_DIR
# Arguments:
#   dir - The directory to back up, relative to the NFS directory
# Aliases:
#   None
#######################################
nfs_dir_backup() {
  (
    dir=$1
    cd $NFS_DIR
    d=$(mktemp -d)
    tar -czf $d/$dir.tgz $dir
    echo "Created backup $d/$dir.tgz"
  )
}

#######################################
# Back up the mirrors directory on the NFS share. See nfs_dir_backup
# Globals:
#   None
# Arguments:
#   None
# Aliases:
#   None
#######################################
mirrors_backup() {
  nfs_dir_backup mirrors
}
