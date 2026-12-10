#!/bin/bash
# Load the redborder environment (RVM) so commands run by recipes keep the same PATH as before.
# cinc-client itself runs on the Cinc Workstation embedded Ruby: its binstub clears GEM_HOME/GEM_PATH.
source /etc/profile
rvm gemset use default &>/dev/null
# /etc/sysconfig/chef-client is written by the first successful chef run. Until then (e.g. the run of
# rb_register_finish.sh failed) use the same defaults, so the service keeps retrying every interval
# instead of exiting on 'missing argument: -s' and restarting every few seconds.
[ -f /etc/sysconfig/chef-client ] && source /etc/sysconfig/chef-client
CONFIG=${CONFIG:-/etc/chef/client.rb}
INTERVAL=${INTERVAL:-300}
SPLAY=${SPLAY:-100}
exec /opt/cinc-workstation/bin/cinc-client -c $CONFIG -i $INTERVAL -s $SPLAY $OPTIONS
