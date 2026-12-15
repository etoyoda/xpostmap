#!/bin/sh

set -Ceuo pipefail

now=$(LANG=C date +%s)
reftime=$(expr \( $now - 3960 \) / 3600 / 3 \* 3 \* 3600 )
set $(LANG=C TZ=UTC+0 date --date="@${reftime}" +"%Y %m %d %H")
yy=$1
mm=$2
dd=$3
hh=$4

pubdir=/nwp/u3
test -d $pubdir

mailer=/nwp/bin/send_png_mail.rb
test -x $mailer

cd $(dirname $0)
source venv/bin/activate

bn=sfcplot${yy}-${mm}-${dd}T${hh}Zjp

url=https://toyoda-eizi.net/nwp/p2/${yy}-${mm}-${dd}T${hh}Z-plot/${bn}.html
png=${pubdir}/${bn}.png
rm -f ${png}
npx playwright screenshot --wait-for-timeout=3000 ${url} ${png} > /dev/null

${mailer} ${png}
: all okay
