#!/bin/sh
#
# 2009-06-17 Sylvain Robitaille

mypath=`dirname $0`
PATH=${mypath}:$PATH

WEBHOME=/public/home/therockgarden/htdocs

cd ${WEBHOME} && collect_daily_stats && mailstats.graph
