#!/bin/sh

# Be your own username (root not required) In fact, for security and
# safety, it is preferred that you not be root!  This script uses
# absolute paths (probably a mistake?), so it is not necessary to run
# it from any particular directory.

#
# Get the latest sources, and config files for Doxygen
#
cd /h/users/max/dox/dox
cvs update -P -d 
cd /h/users/max/dox/lesser-panda/multicast
cvs update -P -d 

#
# Make this script executable, for tomorrow's update!
#
cd /h/users/max/dox/dox/lesser-panda
chmod 774 *.sh

#
# Remove old out-of date Infiniscape Doxygen documentation files
#
cd /h/www/htdocs/dox/lesser-panda/multicast
rm -rf *

#
# Run doxygen
#
cd /h/users/max/dox/dox/lesser-panda
doxygen doxyfile.cfg

#
# fix permissions, (otherwise won't be able to run installdox below)
#
cd /h/www/htdocs/dox/lesser-panda/multicast
chmod -R 775 *

#
# Run installdox to fix links to "external" documentation, like CS,
# WX, etc.
# [not necessary, if you configure the Doxyfile-is.cfg correctly]
#cd /data/isdk/dox/is/html
#./installdox -l jabba_tagfile@../../jabba/html 
#./installdox -l cs_tagfile@../../cs/html 
#./installdox -l wx2_tagfile@../../wx2/html

#
# fix permissions, so that Apache will serve them on the Web
# [not necessary, if installdox isn't run]
#cd /data/isdk/dox/
#chmod -R 775 *


# FIRST TIME FRESH CHECKOUT:
# In /data/isdk/, issue the following command:

# cvs -d /usr/cvsroot checkout -P root/infiniscape/code


