#
# Burp backup
#

include:
 - certs

/etc/apt/trusted.gpg.d/burp.gpg:
  file.absent

/etc/apt/sources.list.d/burp.list:
  file.absent
