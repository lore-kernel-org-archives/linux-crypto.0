Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493433;
	b=zPZHOhHOk0vRtv7Zljb7WYMnDgnzbBJrDcy/1jxTACTRCzIVEU9UEMxzs8yU/kW4Mzsk
	 +7WXRiaaqp03Kmcp0W3/iTYrOu0uWT2l3YFOHbP26pr+1PMvcsiHQwPrBNR+b8csYz/7w
	 2UeRFqcpVlnhF5kFeBw1IfVdQK48tgu2GLzyrcqgm76uFJRbqXvnbXmhtmNbz8LxcUX2Q
	 zFcuIW/GZqdGos0hxGrG8QPoQO9DCh9DLsIZmNLnNPx7hy663uIe5lVKDfj/sT3j6BioI
	 j8sge4UXmOf3YVuZKbyf0y75ckYawP5XT8ptNbSQvf0PysAnbnPg7cY+jk7qal/K6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GBRx2fjjf2Lu8KkRHoRZ7Rdk1GQJ/iV2gme818MkDxY=;
	b=TaDqf1Dn2ajDwzy50DMN/PbinX8FTgaxH8w90bwis18IKF/S2H5kRn5vol2pJe1auUSk
	 wpzsRLXFLJhYKEYuMcJK5E2o+eK5txM3iGrIGdTUxI/wfdJ2Oa2ZNBlJuaeiUPSFsMLs0
	 filQkW/IVue4jof9sZfdJ5j5jE5nVojHQE4w27nUXOhpt3svXHBpB+jQkv4b+o4QlTxIo
	 xm8MQZWnk53c5RCCtYM9f2R7Y6TRp5A2wisBElFC1MLOHzzS5n2yCOCUyFJ9HRBz0gPxs
	 PpSL2sR92O68YNFnqV2+167+Kvo8jss4YBZFH9KuAEQvETPkzldtCIACJtZR+NQfvCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2ccT4Jx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BA0D5606A31D;
	Thu, 17 Dec 2026 07:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2ccT4Jx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 586C41F01566;
	Thu, 17 Dec 2026 07:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493433;
	bh=GBRx2fjjf2Lu8KkRHoRZ7Rdk1GQJ/iV2gme818MkDxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G2ccT4Jx+mWwZBOowYv55zr3o/Dk4+OxAmcxhBKJ79GgsZK4A8TTYBSJp+umy9atV
	 2VZ7vjc3PNRHbNkDNuWbti3PFM5ne6B2FQm5KSW9sP52mpEwOQnx2Hx5GhW7Z0GPCr
	 KJLCPFH5/JG48e1CCyiXHloJ2lugiieMAQyNOIclWKK8fiAXizmLxnmvgJst5Trpsh
	 lu2KL/wD7oqavXK7SyXtMrDdgbWHF3bajkgY+QHDYUYoJTqi5eykfGsBCehaRBy7Fy
	 0XR8JZQe6wf/1w4CvTJ4MzouhA8ETX+QeYbEtTBTDZ0KGU9+0g5yxvOIrfPhlMeGtU
	 bzt0bgJ5F4iJg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: jarkko.sakkinen@opinsys.fi,
	jarkko@kernel.org,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	a.fatoum@pengutronix.de,
	ardb@kernel.org,
	david@sigma-star.at,
	dhowells@redhat.com,
	dmitry.kasatkin@gmail.com,
	ebiggers@kernel.org,
	eric.snowberg@oracle.com,
	gustavoars@kernel.org,
	hare@kernel.org,
	James.Bottomley@HansenPartnership.com,
	jmorris@namei.org,
	Jason@zx2c4.com,
	jgg@ziepe.ca,
	corbet@lwn.net,
	kees@kernel.org,
	zohar@linux.ibm.com,
	paul@paul-moore.com,
	kernel@pengutronix.de,
	peterhuewe@gmx.de,
	rdunlap@infradead.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	skhan@linuxfoundation.org,
	upstream+dcp@sigma-star.at,
	sumit.garg@kernel.org
Subject: [PATCH v5 37/37] selftests: trusted-keys: Exercise TPMKey policies and key recovery
Date: Thu, 17 Dec 2026 09:43:42 +0200
Message-ID: <20261217074342.237968-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-38-jarkko@kernel.org>
References: <20261217000802.3450604-38-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The TPM2 selftests do not exercise TPMKey policies through trusted keys.
Test hierarchy parents, PolicyAuthValue, PolicyAuthorize and PolicyOR.
Verify that recovered keys unlock dm-crypt volumes and restore EVM keys.

Use tpm2sh from Bash to build the policies and load the keys. Skip the
tests if tpm2sh 1.4.6 or newer is unavailable.

For modular trusted keys, also test recovery after reloading trusted.ko
and rebinding the TPM driver. Run these tests before dm-crypt pins
trusted.ko and look up the default TPM again after a rebind.

Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS                                   |   1 +
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/trusted-keys/Makefile |   8 +
 tools/testing/selftests/trusted-keys/config   |  12 +
 tools/testing/selftests/trusted-keys/keys.sh  | 366 ++++++++++++++++++
 .../testing/selftests/trusted-keys/policy.sh  | 135 +++++++
 .../selftests/trusted-keys/validate.sh        |  88 +++++
 7 files changed, 611 insertions(+)
 create mode 100644 tools/testing/selftests/trusted-keys/Makefile
 create mode 100644 tools/testing/selftests/trusted-keys/config
 create mode 100644 tools/testing/selftests/trusted-keys/keys.sh
 create mode 100644 tools/testing/selftests/trusted-keys/policy.sh
 create mode 100755 tools/testing/selftests/trusted-keys/validate.sh

diff --git a/MAINTAINERS b/MAINTAINERS
index e0acbdfc9ae1..198aad1137e2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15034,6 +15034,7 @@ F:	Documentation/security/keys/trusted-encrypted.rst
 F:	include/keys/trusted-type.h
 F:	include/keys/trusted_tpm.h
 F:	security/keys/trusted-keys/
+F:	tools/testing/selftests/trusted-keys/
 K:	\bTPMKey\b
 
 KEYS-TRUSTED-CAAM
diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index 841edc9ff3fd..da1803735843 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -144,6 +144,7 @@ TARGETS += timers
 endif
 TARGETS += tmpfs
 TARGETS += tpm2
+TARGETS += trusted-keys
 TARGETS += tty
 TARGETS += ublk
 TARGETS += uevent
diff --git a/tools/testing/selftests/trusted-keys/Makefile b/tools/testing/selftests/trusted-keys/Makefile
new file mode 100644
index 000000000000..3202dc0594a0
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/Makefile
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+TEST_PROGS := validate.sh
+TEST_FILES := keys.sh policy.sh
+TEST_INCLUDES := ../kselftest/ktap_helpers.sh
+
+include ../lib.mk
diff --git a/tools/testing/selftests/trusted-keys/config b/tools/testing/selftests/trusted-keys/config
new file mode 100644
index 000000000000..27c784d42c64
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/config
@@ -0,0 +1,12 @@
+CONFIG_BLK_DEV_DM=y
+CONFIG_BLK_DEV_LOOP=y
+CONFIG_CRYPTO_AES=y
+CONFIG_CRYPTO_XTS=y
+CONFIG_DM_CRYPT=y
+CONFIG_ENCRYPTED_KEYS=y
+CONFIG_KEYS=y
+CONFIG_MD=y
+CONFIG_TCG_TPM=y
+CONFIG_TCG_TPM2_HMAC=y
+CONFIG_TRUSTED_KEYS=y
+CONFIG_TRUSTED_KEYS_TPM=y
diff --git a/tools/testing/selftests/trusted-keys/keys.sh b/tools/testing/selftests/trusted-keys/keys.sh
new file mode 100644
index 000000000000..305fb2820c52
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/keys.sh
@@ -0,0 +1,366 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+set -Eeo pipefail
+source ./policy.sh
+
+skip()
+{
+	echo "$*"
+	exit 4
+}
+
+need()
+{
+	local tool
+
+	for tool; do
+		command -v "$tool" >/dev/null || skip "$tool required"
+	done
+}
+
+add()
+{
+	keyctl add trusted "$1" "$2" @s
+}
+
+# tpm2sh loads into the user keyring. Move the recovered key into the
+# test's anonymous session before the consumer looks it up by name.
+load_policy()
+{
+	local id
+
+	# KEYCTL_MOVE needs possession of the source key.
+	keyctl link @u @s || return 1
+	id=$(printf '%s' "$2" | xxd -r -p | tpm2sh load "$owner" --kernel "$1") || return 1
+	if ! keyctl move "$id" @u @s; then
+		keyctl unlink "$id" @u
+		return 1
+	fi
+	keyctl unlink @u @s || return 1
+	printf '%s\n' "$id"
+}
+
+unlink()
+{
+	keyctl unlink "$1" @s
+}
+
+ring_contains()
+{
+	local list
+
+	list=$(keyctl rlist @s)
+	[[ $list == "$1" ]]
+}
+
+reject()
+{
+	local expected=$1 payload=$2 result
+	shift 2
+
+	if result=$("$@" keyctl add trusted rejected "$payload" @s 2>&1) ||
+	   [[ $result != "add_key: $expected" ]]; then
+		printf 'Expected add_key: %s; got: %s\n' "$expected" "$result"
+		return 1
+	fi
+	ring_contains ''
+}
+
+recover()
+{
+	local key blob loaded
+
+	key=$(add sealed "$seal")
+	blob=$(keyctl pipe "$key")
+	unlink "$key"
+	blob=$(with_policy "$blob" "$policy")
+	if (($# == 2)); then
+		reject "$2" "load $blob$1"
+	else
+		loaded=$(add recovered "load $blob$1")
+		ring_contains "$loaded"
+		unlink "$loaded"
+	fi
+}
+
+find_tpm()
+{
+	local path index lowest=
+
+	for path in /sys/class/tpm/tpm*; do
+		index=${path##*tpm}
+		[[ $index =~ ^[0-9]+$ ]] || continue
+		if [[ -z $lowest ]] || ((index < lowest)); then
+			lowest=$index
+			tpm=$path
+		fi
+	done
+	[[ -n $lowest && -c /dev/tpmrm$lowest ]] || skip 'TPM 2.0 required'
+}
+
+has_cap()
+{
+	local field value
+
+	while read -r field value; do
+		if [[ $field == CapEff: ]]; then
+			value=0x$value
+			(( (value & (1 << $1)) != 0 ))
+			return
+		fi
+	done </proc/self/status
+	return 1
+}
+
+require_tpm_keys()
+{
+	local probe
+
+	# Only the TPM 2.0 backend requires an explicit parent on "new".
+	if probe=$(add probe 'new 32' 2>&1); then
+		unlink "$probe"
+		skip 'TPM 2.0 trusted-key backend required'
+	fi
+	case $probe in
+	'add_key: Invalid argument') ;;
+	'add_key: No such device'|'add_key: Required key not available')
+		skip 'TPM trusted keys required' ;;
+	*) echo "$probe"; return 1 ;;
+	esac
+}
+
+reload_module()
+{
+	local blob module plan action path
+	local root=/sys/module/trusted
+
+	# The EXIT handler needs this state after a failed command unwinds locals.
+	device='' driver='' name='' restore='' key=''
+	modules=()
+	[[ ${TRUSTED_KEYS_TEST_VM:-0} == 1 ]] ||
+		skip 'Set TRUSTED_KEYS_TEST_VM=1 in a disposable VM with a vTPM'
+	has_cap 16 || skip 'CAP_SYS_MODULE required'
+	need modprobe rmmod
+	[[ $(</proc/sys/kernel/modules_disabled) == 0 ]] || skip 'Module changes disabled'
+	if [[ $1 == rebind ]]; then
+		[[ -r /sys/class/dmi/id/sys_vendor && $(</sys/class/dmi/id/sys_vendor) == QEMU ]] ||
+			skip 'QEMU guest required for TPM rebind'
+		need realpath
+		device=$(realpath "$tpm/device")
+		driver=$(realpath "$device/driver")
+		name=${device##*/}
+		[[ -w $driver/bind && -w $driver/unbind ]] || skip 'TPM driver controls required'
+	fi
+	if [[ -d $root ]]; then
+		[[ -r $root/refcnt && $(<"$root/refcnt") == 0 ]] ||
+			skip 'An unloadable, unused trusted.ko is required'
+		modprobe --show-depends trusted >/dev/null || skip 'trusted.ko required'
+		require_tpm_keys
+		restore=1
+	else
+		plan=$(modprobe -n -v --first-time trusted source=tpm) || skip 'trusted.ko required'
+		while read -r action path _; do
+			[[ $action == insmod && $path == /*.ko* ]] ||
+				skip 'Cannot track trusted.ko dependencies'
+			module=${path##*/}
+			module=${module%%.ko*}
+			modules=("${module//-/_}" "${modules[@]}")
+		done <<<"$plan"
+		[[ ${modules[0]} == trusted ]] || skip 'trusted.ko required'
+	fi
+
+	trap 'cleanup_modules "$?"' EXIT
+	if [[ ! $restore ]]; then
+		modprobe --first-time trusted source=tpm
+	fi
+	key=$(add sealed "$seal")
+	blob=$(keyctl pipe "$key")
+	[[ ${blob,,} == 30*"$sealed_data"* ]]
+	unlink "$key"
+	key=''
+	rmmod trusted
+	if [[ $1 == rebind ]]; then
+		printf '%s' "$name" >"$driver/unbind"
+		[[ ! -e $tpm ]]
+		printf '%s' "$name" >"$driver/bind"
+		[[ -d $device/driver ]]
+	fi
+	modprobe --first-time trusted source=tpm
+	key=$(add recovered "load $blob")
+	ring_contains "$key"
+	unlink "$key"
+	key=''
+	ring_contains ''
+	exit 0
+}
+
+cleanup_modules()
+{
+	local rc=$1 module
+
+	if [[ $key ]]; then
+		unlink "$key" || rc=1
+	fi
+	if [[ $driver && ! -d $device/driver ]]; then
+		printf '%s' "$name" >"$driver/bind" || rc=1
+	fi
+	if [[ $restore && ! -d /sys/module/trusted ]]; then
+		modprobe --first-time trusted source=tpm || rc=1
+	fi
+	for module in "${modules[@]}"; do
+		if [[ -d /sys/module/$module ]]; then
+			rmmod "$module" || rc=1
+		fi
+	done
+	exit "$rc"
+}
+
+open_volume()
+{
+	dmsetup create "$map" --table "$table"
+	mapped=1
+	# The test VM may have devtmpfs but no udev daemon.
+	dmsetup mknodes "$map"
+	[[ -b /dev/mapper/$map ]]
+}
+
+crypt_roundtrip()
+{
+	local key blob table rc=0 targets
+
+	loop='' mapped=''
+	need dmsetup losetup truncate dd cmp mktemp
+	[[ -c /dev/mapper/control && -c /dev/loop-control ]] || skip 'dm and loop devices required'
+	targets=$(dmsetup targets)
+	if [[ ! $targets =~ (^|$'\n')crypt[[:space:]] ]]; then
+		need modprobe
+		modprobe dm_crypt || skip 'dm-crypt required'
+	fi
+	work=$(mktemp -d)
+	map=trusted-keys-${work##*.}
+	trap 'cleanup_crypt "$?"' EXIT
+	truncate -s 1M "$work/disk"
+	dd if=/dev/urandom of="$work/plain" bs=512 count=1 iflag=fullblock status=none
+	loop=$(losetup -f --show "$work/disk")
+	table="0 2048 crypt aes-xts-plain64 :64:trusted:$map 0 $loop 0"
+
+	key=$(add "$map" "$seal")
+	open_volume
+	dd if="$work/plain" of="/dev/mapper/$map" conv=nocreat,fsync status=none
+	blob=$(keyctl pipe "$key")
+	blob=$(with_policy "$blob" "$policy")
+	unlink "$key"
+	dmsetup remove "$map"
+	mapped=
+	dmsetup mknodes "$map"
+
+	dd if="$work/disk" of="$work/cipher" bs=512 count=1 iflag=fullblock status=none
+	cmp -s "$work/plain" "$work/cipher" || rc=$?
+	[[ $rc == 1 ]]
+	key=$(load_policy "$map" "$blob")
+	open_volume
+	unlink "$key"
+	dd if="/dev/mapper/$map" of="$work/read" bs=512 count=1 iflag=fullblock status=none
+	cmp "$work/plain" "$work/read"
+	ring_contains ''
+	exit 0
+}
+
+cleanup_crypt()
+{
+	local rc=$1
+
+	if [[ $mapped ]]; then
+		dmsetup remove "$map" || rc=1
+		dmsetup mknodes "$map" || rc=1
+	fi
+	if [[ $loop ]]; then
+		losetup -d "$loop" || rc=1
+	fi
+	rm -rf -- "$work" || rc=1
+	exit "$rc"
+}
+
+evm_roundtrip()
+{
+	local master evm blob restored policy_blob name="master-$$-$RANDOM"
+
+	master=$(add "$name" "$seal")
+	if ! evm=$(keyctl add encrypted evm-key "new trusted:$name 32" @s 2>&1); then
+		[[ $evm == 'add_key: No such device' ]] && skip 'Encrypted keys required'
+		echo "$evm"
+		return 1
+	fi
+	blob=$(keyctl pipe "$evm")
+	unlink "$evm"
+	policy_blob=$(keyctl pipe "$master")
+	policy_blob=$(with_policy "$policy_blob" "$policy")
+	unlink "$master"
+
+	master=$(load_policy "$name" "$policy_blob")
+	evm=$(keyctl add encrypted evm-key "load $blob" @s)
+	restored=$(keyctl pipe "$evm")
+	[[ $restored == "$blob" ]]
+	unlink "$evm"
+	unlink "$master"
+}
+
+# Keep the operation visible even when all it returned was an exit status.
+trap 'echo "Failed: $BASH_COMMAND" >&2' ERR
+find_tpm
+case $1 in
+negative_parent|padded_parent) ;;
+*) [[ ${TRUSTED_KEYS_EMPTY_OWNER:-0} == 1 ]] ||
+	   skip 'Set TRUSTED_KEYS_EMPTY_OWNER=1 for empty TPM owner auth' ;;
+esac
+case $1 in
+negative_parent|padded_parent|unprivileged) ;;
+*) has_cap 21 || skip 'CAP_SYS_ADMIN required to seal under the owner hierarchy' ;;
+esac
+case $1 in
+reload|rebind) reload_module "$1" ;;
+*) require_tpm_keys ;;
+esac
+case $1 in
+negative_parent)
+	reject 'Bad message' "load 3012${sealed_data}02048100000104000400" ;;
+padded_parent)
+	reject 'Bad message' "load 3010${sealed_data}0202000104000400" ;;
+unprivileged)
+	if has_cap 21; then
+		need setpriv
+		reject 'Operation not permitted' "$seal" setpriv --bounding-set=-sys_admin
+	else
+		reject 'Operation not permitted' "$seal"
+	fi ;;
+keyauth)
+	reject 'Invalid argument' "$seal keyauth=0100000000000000000000000000000000000000" ;;
+password|authvalue)
+	digest=$(tpm2sh policy sha256 'authvalue()')
+	seal+=" blobauth=test policydigest=$digest"
+	if [[ $1 == password ]]; then
+		policy=a10e300c300aa0040202018ca1020400
+		recover ' blobauth=test' 'Operation not supported'
+	else
+		policy=a10e300c300aa0040202016ba1020400
+		recover ' blobauth=test'
+	fi ;;
+authorize|alternatives)
+	signed_policy "$1"
+	recover '' ;;
+empty_policy)
+	policy=a1023000a3023000
+	recover '' ;;
+mismatch)
+	pcr_policy "$tpm" mismatch 64
+	recover '' 'Invalid argument' ;;
+direct|recovery)
+	pcr_policy "$tpm" "$1" 64
+	crypt_roundtrip ;;
+evm)
+	pcr_policy "$tpm" direct 32
+	evm_roundtrip ;;
+*) exit 1 ;;
+esac
+ring_contains ''
diff --git a/tools/testing/selftests/trusted-keys/policy.sh b/tools/testing/selftests/trusted-keys/policy.sh
new file mode 100644
index 000000000000..3274591a97b2
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/policy.sh
@@ -0,0 +1,135 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+owner=40000001
+seal="new 32 keyhandle=$owner"
+sealed_data=06066781050a0105
+
+# Insert optional fields into the TPMKey emitted by the kernel. Leave its
+# parent and TPM2B_PUBLIC/TPM2B_PRIVATE untouched.
+with_policy()
+{
+	local blob=${1,,} fields=$2 body prefix
+
+	[[ $blob =~ ^30(8[12])?[[:xdigit:]]+$ ]] || return 1
+	case ${blob:2:2} in
+	81) body=${blob:6} ;;
+	82) body=${blob:8} ;;
+	*) body=${blob:4} ;;
+	esac
+	[[ $body == "$sealed_data"* ]] || return 1
+	prefix=$sealed_data
+	case ${body#"$prefix"} in
+	a0030101??*) prefix+=${body:${#prefix}:10} ;;
+	esac
+	tlv 30 "$prefix$fields${body#"$prefix"}"
+}
+
+# Wrap the small, known TPMKey fixtures below (lengths fit in two bytes).
+tlv()
+{
+	local tag=$1 value=$2 len=$((${#2} / 2))
+
+	printf '%s' "$tag"
+	if ((len < 128)); then
+		printf '%02x' "$len"
+	elif ((len < 256)); then
+		printf '81%02x' "$len"
+	else
+		printf '82%04x' "$len"
+	fi
+	printf '%s' "$value"
+}
+
+policy_command()
+{
+	tlv 30 "a0040202$1$(tlv a1 "$(tlv 04 "$2")")"
+}
+
+pcr_command()
+{
+	# TPMKey stores the PCR selection before the digest (policy hash order).
+	policy_command 017f "00000001000b03800800$1"
+}
+
+auth_branch()
+{
+	tlv 30 "$(tlv a1 "$(tlv 30 "$1")")"
+}
+
+pcr_policy()
+{
+	local bank=$1/pcr-sha256 mode=$2 size=$3 hash=sha256 pcr7 pcr11 pcr other
+	local live branch offline first last params
+	[[ -r $bank/7 && -r $bank/11 ]] || skip 'SHA-256 PCR bank required'
+	read -r pcr7 <"$bank/7"
+	read -r pcr11 <"$bank/11"
+	[[ $pcr7 =~ ^[[:xdigit:]]{64}$ && $pcr11 =~ ^[[:xdigit:]]{64}$ ]]
+	if [[ $mode != direct ]]; then
+		hash=sha384
+	fi
+	need xxd "${hash}sum"
+	pcr=$(printf '%s' "$pcr7$pcr11" | xxd -r -p | "${hash}sum")
+	pcr=${pcr%% *}
+	live="pcr(sha256:7,11:$pcr)"
+	last=$(pcr_command "$pcr")
+	if [[ $mode == direct ]]; then
+		digest=$(tpm2sh policy "$hash" "$live")
+		policy=$(tlv a1 "$(tlv 30 "$last")")
+	else
+		# Change one bit of the expected digest without extending the TPM PCRs.
+		printf -v other '%02x%s' "$((16#${pcr:0:2} ^ 1))" "${pcr:2}"
+		offline="pcr(sha256:7,11:$other)"
+		digest=$(tpm2sh policy "$hash" "$offline or $live")
+		branch=$(tpm2sh policy "$hash" "$offline")
+		params="000000020030$branch"
+		branch=$(tpm2sh policy "$hash" "$live")
+		params+="0030$branch"
+		first=$(pcr_command "$other")
+		if [[ $mode == mismatch ]]; then
+			first=$last
+		fi
+		policy=$(tlv a1 "$(tlv 30 "$(policy_command 0171 "$params")")")
+		policy+=$(tlv a3 "$(tlv 30 "$(auth_branch "$first")$(auth_branch "$last")")")
+	fi
+	seal="new $size keyhandle=$owner hash=$hash policydigest=$digest"
+}
+
+# TPM2B_PUBLIC of the P-256 signer followed by an empty policyRef.
+signer=00560023000b00040040000000100010000300100020
+signer+=eb9b75c3ebaf5b01a4ae674b728216623caf89183b9e5de4cf7d83cf7b9c9846
+signer+=0020ee6bb1a3452878ab388a57a48bbb380d762795729dc0dc39cff1f0d8a0eda33f0000
+authorize=a16a30683066a0040202016aa15e045c${signer}0010
+
+signed_branch()
+{
+	# PolicyCommandCode followed by PolicyAuthorize. The signature uses
+	# SHA-256 (the signer's nameAlg) even in the SHA-384 policy session.
+	printf '%s' "3081c7a181c43081c1300ea0040202016ca1060404$1"
+	printf '%s' "3081aea0040202016aa181a50481a2${signer}0018000b0020${2}0020$3"
+}
+
+signed_policy()
+{
+	local digest branch
+
+	if [[ $1 == authorize ]]; then
+		digest=47e2b161cb9e509ae3131c116c2fbdc8190bf40fed44e0532a1b89547c6c3531
+		seal+=" policydigest=$digest"
+		branch=$(signed_branch 0000015e \
+			c68de4a41636abacdbfe5257de93b9f9600eda4c0b307c96af834910d1378a0e \
+			c5e5d7ed625c9090a3d7af591b6437fe51ab09edc940bed7985a08e621a967db)
+		policy=${authorize}a381cd3081ca$branch
+	else
+		digest=d1d43db5256983b205550fffd3123217d18106d59b74512a7f5bf83847e9ff5e
+		digest+=5983d8f91dfcdead5c083db102f46c2d
+		seal+=" hash=sha384 policydigest=$digest"
+		policy=${authorize}a382019830820194
+		policy+=$(signed_branch 0000014b \
+			10dd15140719c3963732b46f2614d09a40fc225e805aee760b5a44d23bb7b857 \
+			1c6d5b1306608788233fbfc2f981b66639fc926b93bbfb340c11ffe9a86b48da)
+		policy+=$(signed_branch 0000015e \
+			7389716dfc0e74f23ad879c15da6ead2046ddf4d1e224c8a3d4dacd326335d89 \
+			dcfe4e1d28763998361ae60f4d9403ce48cbcb1294ff15cd680cf9eb7f644b4f)
+	fi
+}
diff --git a/tools/testing/selftests/trusted-keys/validate.sh b/tools/testing/selftests/trusted-keys/validate.sh
new file mode 100755
index 000000000000..d3dbbb37b6f6
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/validate.sh
@@ -0,0 +1,88 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+# Set TRUSTED_KEYS_EMPTY_OWNER=1 only for a TPM with empty owner auth.
+# Set TRUSTED_KEYS_TEST_VM=1 only in a disposable VM with a vTPM.
+
+export LC_ALL=C
+cd "$(dirname "$0")" || exit 1
+source ../kselftest/ktap_helpers.sh || exit 1
+
+# Loading dm-crypt can pin trusted.ko. Run both lifecycle tests first.
+mapfile -t tests <<'EOF'
+0x01 negative_parent Reject a negative ASN.1 parent handle
+0x02 padded_parent Reject a redundant leading zero in the parent handle
+0x03 unprivileged Require CAP_SYS_ADMIN for a hierarchy parent
+0x04 keyauth Reject nonzero keyauth for a hierarchy parent
+0x05 password Reject PolicyPassword in a TPMKey file
+0x06 authvalue Unseal with PolicyAuthValue and blobauth
+0x07 authorize Unseal with a signed PolicyAuthorize branch
+0x0b mismatch Reject a branch with the wrong PolicyOR digest
+0x0c reload Recover a sealed key after reloading trusted.ko
+0x0d rebind Recover a sealed key after rebinding the TPM driver
+0x0e empty_policy Unseal with empty policy and authPolicy sequences
+0x0f alternatives Skip a signed Duplicate branch in a SHA-384 policy
+0x08 direct Unlock a dm-crypt volume with PCRs 7 and 11
+0x09 recovery Unlock a dm-crypt volume via SHA-384 PolicyOR recovery
+0x0a evm Restore an encrypted EVM key under a trusted master
+EOF
+
+case "${1:-}" in
+-l)
+	[[ $# == 1 ]] || exit 1
+	printf '%s\n' "${tests[@]}"
+	exit 0 ;;
+-t)
+	[[ $# == 2 ]] || { echo 'Missing test ID' >&2; exit 1; }
+	for test in "${tests[@]}"; do
+		if [[ ${test%% *} == "$2" ]]; then
+			tests=("$test")
+			break
+		fi
+	done
+	((${#tests[@]} == 1)) || { echo "Unknown test: $2" >&2; exit 1; } ;;
+'') [[ $# == 0 ]] || exit 1 ;;
+*) echo "Usage: $0 [-l | -t ID]" >&2; exit 1 ;;
+esac
+
+skip_all()
+{
+	ktap_skip_all "$@"
+	exit "$KSFT_SKIP"
+}
+
+ktap_print_header
+for tool in tpm2sh keyctl sort; do
+	command -v "$tool" >/dev/null || skip_all "$tool required"
+done
+version=$(tpm2sh --version) || skip_all 'Cannot determine tpm2sh version'
+if [[ ! $version =~ ^tpm2sh\ ([0-9]+)\.([0-9]+)\.([0-9]+)$ ]] ||
+   ! printf '1.4.6\n%s\n' "${version#tpm2sh }" | sort -VC; then
+	skip_all "tpm2sh 1.4.6 or newer required, found $version"
+fi
+[[ -d /sys/class/tpm ]] || skip_all 'TPM 2.0 required'
+keyctl session - true >/dev/null 2>&1 || skip_all 'Session keyrings required'
+
+ktap_set_plan "${#tests[@]}"
+for test in "${tests[@]}"; do
+	read -r id name title <<<"$test"
+	# Give each test an anonymous session keyring, including on failure.
+	log=$(keyctl session - bash keys.sh "$name" 2>&1)
+	rc=$?
+	if ((rc)); then
+		while read -r line; do
+			ktap_print_msg "$line"
+		done <<<"$log"
+	fi
+	case $rc in
+	0) ktap_test_pass "$id $title" ;;
+	4) ktap_test_skip "$id $title" ;;
+	*) ktap_test_fail "$id $title" ;;
+	esac
+done
+if ((KTAP_CNT_SKIP == KSFT_NUM_TESTS)); then
+	ktap_print_totals
+	exit "$KSFT_SKIP"
+fi
+ktap_finished
-- 
2.47.3

