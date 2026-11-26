dhcp_flags() {
	if [ -z "$1" ]
	then
		echo "Put a paramater"
		exit 1
	fi

	while [[ $# -gt 0 && ! "$1" =~ ^-- ]]
	do
		case "$1" in
    		-i)
			if [[ -z "$2" ]]
			then
				echo "Put a interface"
				exit 1
			fi
        		INTERFACE="$2"
            	shift 2
            	;;
        	-dns)
			if [[ -z "$2" ]]
			then
				echo "Put the DNS"
				exit 1
			fi
	        	DNS="$2"
    	    	shift 2
        		;;
        *)
        	echo "Invalid DHCP Option"
        	exit 1
        	;;
    	esac
	done

	export INTERFACE
	export DNS

}

static_flags() {
	if [ -z "$1" ]
	then
		echo "Put a paramater"
		exit 1
	fi

	while [[ $# -gt 0 && ! "$1" =~ ^-- ]]
	do

		if [[ -z "$2" ]]
		then
			echo "Don't let null"
			exit 1
		fi
		case "$1" in
			-i)
				INTERFACE="$2"
				shift 2
				;;
			-ip)
				ADDRESS="$2"
				shift 2
				;;
			-mask)
				NETMASK="$2"
				shift 2
				;;
			-gw)
				GATEWAY="$2"
				shift 2;
				;;
			-dns)
				DNS="$2"
				shift 2;
				;;
			*)
				echo "Invalid Static option"
				exit 1
				;;
		esac
	done
}

network_manager_flags() {
	while [[ $# -gt 0 && ! "$1" =~ ^-- ]]
	do
		case "$1" in
			--network-manager);;
		esac
	done
}