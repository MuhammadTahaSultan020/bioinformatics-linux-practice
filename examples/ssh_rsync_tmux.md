# SSH / rsync / tmux notes

Commands practised (no keys or hostnames are stored in this repo):

```bash
ssh-keygen -t ed25519                 # generate a key pair
ssh-copy-id user@remote-host          # install the public key remotely
ssh user@remote-host                  # key-based login (no password)
rsync -avz data/ user@remote-host:~/data/   # sync a directory
tmux new -s work                      # start a detachable session
# Ctrl-b d detaches; the job keeps running after logout
tmux attach -t work                   # reattach later
```
