# TPTransfer

A basic `rsync` based interface for file transfer to android tablets. Leverages
SimpleSSHD and `rsync` to provide wireless interface to easy file transfer. 


## Setup

- Install [SimpleSSHD](https://www.galexander.org/software/simplesshd/) on your target android tablet. Configure using ssh-keys. 

- Create "Documents" directory in project directory

- Run `sync_to_tablet.sh -i IP_ADDR -p PORT`. Defaults to port 2222 (used by
  SimpleSSHD). If not ip address is specified, the script will prompt accordingly.

