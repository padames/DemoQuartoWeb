#!/usr/bin/env bash

#Prepare the credentials for git to ssh into the remote

eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
git push --set-upstream origin main
git push
