
# LAMP role: Apache + PHP + extras

# Apache
package { 'apache2': ensure => installed }

# PHP core
package { 'php':
  ensure  => installed,
  require => Package['apache2'],
  notify  => Service['apache2'],
}

# Step 3 extra PHP bits
package { 'libapache2-mod-php':
  ensure  => installed,
  require => [Package['apache2'], Package['php']],
  notify  => Service['apache2'],
}

package { 'php-cli':
  ensure  => installed,
  require => Package['php'],
}

package { 'php-mysql':
  ensure  => installed,
  require => Package['php'],
}

# Step 4: manage phpinfo test page (uses your local file)
file { '/var/www/html/phpinfo.php':
  source  => '/home/steph/sjo_inet4031_puppet_lab9/phpinfo.php',
  require => Package['apache2'],
  notify  => Service['apache2'],
}

# Keep Apache running
service { 'apache2':
  ensure  => running,
  enable  => true,
  require => [Package['apache2'], Package['php']],
}

# MariaDB server (package + service)
package { 'mariadb-server': ensure => installed }

service { 'mariadb':
  ensure  => running,
  enable  => true,
  require => Package['mariadb-server'],
}
