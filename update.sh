#!/bin/bash

echo "#EXTM3U" > combined.m3u

curl -s https://iptv-org.github.io/iptv/countries/az.m3u | tail -n +2 >> combined.m3u
curl -s https://iptv-org.github.io/iptv/countries/tr.m3u | tail -n +2 >> combined.m3u
curl -s https://iptv-org.github.io/iptv/countries/ru.m3u | tail -n +2 >> combined.m3u
