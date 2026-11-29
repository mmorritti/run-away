#!/bin/bash
set -e
mkdir -p public/audio
cp index.html manifest.webmanifest icon.svg sw.js public/
if ! command -v espeak-ng >/dev/null; then
  mkdir -p /tmp/runvoice
  cd /tmp/runvoice
  apt-get download espeak-ng espeak-ng-data libespeak-ng1 libpcaudio0
  for f in *.deb; do dpkg-deb -x "$f" root; done
  export LD_LIBRARY_PATH="/tmp/runvoice/root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
  export ESPEAK_DATA_PATH=/tmp/runvoice/root/usr/lib/x86_64-linux-gnu/espeak-ng-data
  export PATH="/tmp/runvoice/root/usr/bin:$PATH"
  cd -
fi
voice(){ espeak-ng -v it -s 145 -w "public/audio/$1.wav" "$2"; }
voice walk "Cammina"
voice run "Corri piano"
voice recover "Recupera camminando"
voice pause "Pausa"
voice done "Test completato"
voice stop "Test terminato"
voice test "Benvenuto in Run Away. La voce italiana è attiva."
python3 -c 'import wave,math,struct; w=wave.open("public/audio/beep.wav","wb"); w.setparams((1,2,16000,0,"NONE","not compressed")); w.writeframes(b"".join(struct.pack("<h",int(5000*math.sin(2*math.pi*740*i/16000))) for i in range(4000))); w.close()'
sed -i 's/\.mp3/\.wav/g;s/v0.3/v0.4/g' public/index.html
sed -i 's/\.mp3/\.wav/g;s/run-away-v03/run-away-v04/g' public/sw.js
