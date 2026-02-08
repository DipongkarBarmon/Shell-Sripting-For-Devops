#!/bin/bash

create_directery(){
   mkdir demo
}

if ! create_directery; then
 echo "The code is bring existed as demo directory is already created"
 exit 1
 fi

echo "This should not work because the code is interrupt"