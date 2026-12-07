#!/bin/bash
sed 's/\/.*\/error_backtrace/error_backtrace/' | diff - "$1"
