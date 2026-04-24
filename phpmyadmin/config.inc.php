<?php
/**
 * phpMyAdmin configuration for Docker setup
 */

declare(strict_types=1);

/**
 * Blowfish secret for cookie encryption - CHANGE THIS!
 */
$cfg['blowfish_secret'] = 'a8b9c0d1e2f3g4h5i6j7k8l9m0n1o2p3'; /* Change this to a random 32-byte string */

/**
 * Servers configuration
 */
$i = 0;

/**
 * First server - MariaDB
 */
$i++;
$cfg['Servers'][$i]['auth_type'] = 'config';
$cfg['Servers'][$i]['host'] = '127.0.0.1';
$cfg['Servers'][$i]['port'] = '3306';
$cfg['Servers'][$i]['user'] = 'root';
$cfg['Servers'][$i]['password'] = '';
$cfg['Servers'][$i]['compress'] = false;
$cfg['Servers'][$i]['AllowNoPassword'] = true;

/**
 * End of servers configuration
 */

$cfg['UploadDir'] = '';
$cfg['SaveDir'] = '';
