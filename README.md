# windows-setup

An auto-unattend file and small collection of scripts to run when setting up a new Windows machine in my home environment.
Most config is handled by group policy after joining domain.

Not intended to be used generically, is specific to my machines.
Yes, binaries don't really belong in a repo.
Setting user level file-type assoications with these binaries only works when UCPD.sys is disabled.

The autounattend file creates the local administrator account with a password of `password`, this is to be changed at the end of installation.

Notes for self, after installing windows with autounattend file:

* Join machine to domain
* Change local administrator account password
* Enable bitlocker
* Install software
* Run scripts from this repo to set file type assocations
