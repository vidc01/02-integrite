#!/bin/bash

dossier="$1"

shasum -a 256 "$dossier"/* > empreintes.txt