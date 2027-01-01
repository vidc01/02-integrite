#!/bin/bash

fichier="$1"

shasum -a 256 "$fichier"