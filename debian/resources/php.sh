#!/bin/sh

#move to script directory so all relative paths work
cd "$(dirname "$0")"

#includes
. ./config.sh
. ./colors.sh
. ./environment.sh

#send a message
verbose "Configuring PHP"

#add the repository
if [ ."$os_name" = ."Ubuntu" ]; then
        #16.10.x - */yakkety/
        #16.04.x - */xenial/
        #14.04.x - */trusty/
        if [ ."$os_codename" = ."trusty" ]; then
                which add-apt-repository || apt-get install -y software-properties-common
                LC_ALL=C.UTF-8 add-apt-repository -y ppa:ondrej/php
        fi
elif [ ."$cpu_architecture" = ."arm" ]; then
	#Pi2 and Pi3 Raspbian, #Odroid
	#if [ ."$os_codename" = ."stretch" ]; then
	#      php_version=7.0
	#fi
	if [ ."$os_codename" = ."buster" ]; then
	      php_version=7.3
	fi
	if [ ."$os_codename" = ."bullseye" ]; then
	      php_version=7.4
	fi
	if [ ."$os_codename" = ."bookworm" ]; then
	      php_version=8.2
	fi
	if [ ."$os_codename" = ."trixie" ]; then
	      php_version=8.4
	fi
	if [ ."$os_codename" = ."forky" ]; then
	      php_version=8.4
	fi
else
	#11.x - bullseye
	#10.x - buster
	#9.x  - stretch
	#8.x  - jessie
	apt-get -y install apt-transport-https lsb-release ca-certificates

	#make sure keyrings directory exits
	mkdir /etc/apt/keyrings

	if [ ."$os_codename" = ."jessie" ]; then
		wget -O - https://packages.sury.org/php/apt.gpg | gpg --dearmor -o /etc/apt/keyrings/php.gpg
		sh -c 'echo "deb [signed-by=/etc/apt/keyrings/php.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
	fi
	if [ ."$os_codename" = ."stretch" ]; then
		wget -O - https://packages.sury.org/php/apt.gpg | gpg --dearmor -o /etc/apt/keyrings/php.gpg
		sh -c 'echo "deb [signed-by=/etc/apt/keyrings/php.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
	fi
	if [ ."$os_codename" = ."buster" ]; then
		wget -O - https://packages.sury.org/php/apt.gpg | gpg --dearmor -o /etc/apt/keyrings/php.gpg
		sh -c 'echo "deb [signed-by=/etc/apt/keyrings/php.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
	fi
	if [ ."$os_codename" = ."bullseye" ]; then
		if [ ."$php_version" = ."8.1" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
		if [ ."$php_version" = ."8.2" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
		if [ ."$php_version" = ."8.3" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
		if [ ."$php_version" = ."8.4" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
	fi
 	if [ ."$os_codename" = ."bookworm" ]; then
		if [ ."$php_version" = ."8.1" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
   			/usr/bin/chmod 644 /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
		if [ ."$php_version" = ."8.2" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
   			/usr/bin/chmod 644 /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
		if [ ."$php_version" = ."8.3" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
   			/usr/bin/chmod 644 /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
		if [ ."$php_version" = ."8.4" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
   			/usr/bin/chmod 644 /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
	fi
 	if [ ."$os_codename" = ."trixie" ]; then
		if [ ."$php_version" = ."8.2" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
   			/usr/bin/chmod 644 /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
		if [ ."$php_version" = ."8.3" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
   			/usr/bin/chmod 644 /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
		if [ ."$php_version" = ."8.4" ]; then
			/usr/bin/apt -y install apt-transport-https lsb-release ca-certificates curl wget gnupg2
			/usr/bin/wget -qO- https://packages.sury.org/php/apt.gpg | gpg --dearmor > /etc/apt/keyrings/sury-php-8.x.gpg
   			/usr/bin/chmod 644 /etc/apt/keyrings/sury-php-8.x.gpg
			/usr/bin/sh -c 'echo "deb [signed-by=/etc/apt/keyrings/sury-php-8.x.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
		fi
	fi
fi
apt-get update -y

#install dependencies
apt-get install -y nginx
if [ ."$php_version" = ."" ]; then
	apt-get install -y php php-cli php-fpm php-pgsql php-sqlite3 php-odbc php-curl php-imap php-xml php-gd php-inotify
fi
if [ ."$php_version" = ."7.1" ]; then
	apt-get install -y --no-install-recommends php7.1 php7.1-common php7.1-cli php7.1-fpm php7.1-pgsql php7.1-sqlite3 php7.1-odbc php7.1-curl php7.1-imap php7.1-xml php7.1-gd php7.1-mbstring php7.1-inotify
fi
if [ ."$php_version" = ."7.2" ]; then
	apt-get install -y --no-install-recommends php7.2 php7.2-common php7.2-cli php7.2-fpm php7.2-pgsql php7.2-sqlite3 php7.2-odbc php7.2-curl php7.2-imap php7.2-xml php7.2-gd php7.2-mbstring php7.2-inotify
fi
if [ ."$php_version" = ."7.3" ]; then
	apt-get install -y --no-install-recommends php7.3 php7.3-common php7.3-cli php7.3-fpm php7.3-pgsql php7.3-sqlite3 php7.3-odbc php7.3-curl php7.3-imap php7.3-xml php7.3-gd php7.3-mbstring php7.3-inotify
fi
if [ ."$php_version" = ."7.4" ]; then
	apt-get install -y --no-install-recommends php7.4 php7.4-common php7.4-cli php7.4-dev php7.4-fpm php7.4-pgsql php7.4-sqlite3 php7.4-odbc php7.4-curl php7.4-imap php7.4-xml php7.4-gd php7.4-mbstring php7.4-inotify
fi
if [ ."$php_version" = ."8.1" ]; then
	apt-get install -y --no-install-recommends php8.1 php8.1-common php8.1-cli php8.1-dev php8.1-fpm php8.1-pgsql php8.1-sqlite3 php8.1-odbc php8.1-curl php8.1-imap php8.1-xml php8.1-gd php8.1-mbstring php8.1-ldap php8.1-inotify php8.1-snmp
fi
if [ ."$php_version" = ."8.2" ]; then
	apt-get install -y --no-install-recommends php8.2 php8.2-common php8.2-cli php8.2-dev php8.2-fpm php8.2-pgsql php8.2-sqlite3 php8.2-odbc php8.2-curl php8.2-imap php8.2-xml php8.2-gd php8.2-mbstring php8.2-ldap php8.2-inotify php8.2-snmp
fi
if [ ."$php_version" = ."8.3" ]; then
	apt-get install -y --no-install-recommends php8.3 php8.3-common php8.3-cli php8.3-dev php8.3-fpm php8.3-pgsql php8.3-sqlite3 php8.3-odbc php8.3-curl php8.3-imap php8.3-xml php8.3-gd php8.3-mbstring php8.3-ldap php8.3-inotify php8.3-snmp
fi
if [ ."$php_version" = ."8.4" ]; then
	apt-get install -y --no-install-recommends php8.4 php8.4-common php8.4-cli php8.4-dev php8.4-fpm php8.4-pgsql php8.4-sqlite3 php8.4-odbc php8.4-curl php8.4-xml php8.4-gd php8.4-mbstring php8.4-ldap php8.4-inotify php8.4-snmp
	apt-get install -y --no-install-recommends php8.4-imap
fi
if [ ."$php_version" = ."8.5" ]; then
	apt-get install -y --no-install-recommends php8.5 php8.5-common php8.5-cli php8.5-dev php8.5-fpm php8.5-pgsql php8.5-sqlite3 php8.5-odbc php8.5-curl php8.5-xml php8.5-gd php8.5-mbstring php8.5-ldap php8.5-inotify php8.5-snmp
	apt-get install -y --no-install-recommends php8.5-imap
fi
if [ ."$php_version" = ."8.6" ]; then
	apt-get install -y --no-install-recommends php8.6 php8.6-common php8.6-cli php8.6-dev php8.6-fpm php8.6-pgsql php8.6-sqlite3 php8.6-odbc php8.6-curl php8.6-xml php8.6-gd php8.6-mbstring php8.6-ldap php8.6-inotify php8.4-snmp
	apt-get install -y --no-install-recommends php8.6-imap
fi

#update config if source is being used
if [ ."$php_version" = ."7.1" ]; then
        verbose "version 7.1"
        php_ini_file='/etc/php/7.1/fpm/php.ini'
fi
if [ ."$php_version" = ."7.2" ]; then
        verbose "version 7.2"
        php_ini_file='/etc/php/7.2/fpm/php.ini'
fi
if [ ."$php_version" = ."7.3" ]; then
        verbose "version 7.3"
        php_ini_file='/etc/php/7.3/fpm/php.ini'
fi
if [ ."$php_version" = ."7.4" ]; then
        verbose "version 7.4"
        php_ini_file='/etc/php/7.4/fpm/php.ini'
fi
if [ ."$php_version" = ."8.1" ]; then
        verbose "version 8.1"
        php_ini_file='/etc/php/8.1/fpm/php.ini'
fi
if [ ."$php_version" = ."8.2" ]; then
        verbose "version 8.2"
        php_ini_file='/etc/php/8.2/fpm/php.ini'
fi
if [ ."$php_version" = ."8.3" ]; then
        verbose "version 8.3"
        php_ini_file='/etc/php/8.3/fpm/php.ini'
fi
if [ ."$php_version" = ."8.4" ]; then
        verbose "version 8.4"
        php_ini_file='/etc/php/8.4/fpm/php.ini'
fi
if [ ."$php_version" = ."8.5" ]; then
        verbose "version 8.5"
        php_ini_file='/etc/php/8.5/fpm/php.ini'
fi
if [ ."$php_version" = ."8.6" ]; then
        verbose "version 8.6"
        php_ini_file='/etc/php/8.6/fpm/php.ini'
fi
sed 's#post_max_size = .*#post_max_size = 80M#g' -i $php_ini_file
sed 's#upload_max_filesize = .*#upload_max_filesize = 80M#g' -i $php_ini_file
sed 's#;max_input_vars = .*#max_input_vars = 8000#g' -i $php_ini_file
sed 's#; max_input_vars = .*#max_input_vars = 8000#g' -i $php_ini_file

#install ioncube
if [ .$cpu_architecture = .'x86' ]; then
	. ./ioncube.sh
fi

#restart php-fpm
systemctl daemon-reload
if [ ."$php_version" = ."7.1" ]; then
        systemctl restart php7.1-fpm
fi
if [ ."$php_version" = ."7.2" ]; then
        systemctl restart php7.2-fpm
fi
if [ ."$php_version" = ."7.3" ]; then
        systemctl restart php7.3-fpm
fi
if [ ."$php_version" = ."7.4" ]; then
        systemctl restart php7.4-fpm
fi
if [ ."$php_version" = ."8.1" ]; then
        systemctl restart php8.1-fpm
fi
if [ ."$php_version" = ."8.2" ]; then
        systemctl restart php8.2-fpm
fi
if [ ."$php_version" = ."8.3" ]; then
        systemctl restart php8.3-fpm
fi
if [ ."$php_version" = ."8.4" ]; then
        systemctl restart php8.4-fpm
fi
if [ ."$php_version" = ."8.5" ]; then
        systemctl restart php8.5-fpm
fi
if [ ."$php_version" = ."8.6" ]; then
        systemctl restart php8.6-fpm
fi

#init.d
#/usr/sbin/service php5-fpm restart
#/usr/sbin/service php7.0-fpm restart
