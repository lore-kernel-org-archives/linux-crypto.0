Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551621;
	b=UYvlbX39LI2qLTw3R1msNDjmMp1vNyyJ1D0vcChBFu9pJ2qGJHsWTOMaBST/xVnjrzzd
	 lfm+Si5jPpOkWiaFnY01I53GreSExOvMYgI1vz1aEeW2JidK3/bpaz5MUCcOXPSzcYyew
	 BkEJYPTmGZiUUGdciFkzpEprAnq39S6yHWTNbHTyXJErZAOS2MmHyiTc3ViM6x+NwlTrV
	 ApJpi7Qc24H/eO2riBPHa2agKbKeYBivlyVKNqOrd8j2CkhhRw7Il0e3BJ1XXF140QbEH
	 o4Q2DfKbKaWxXMfgGGr4KERh0aSdsG8HHxl+DRiUzdOTzELpMoXnVdRpA5axsfKg5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WxBuIVHCX7lEeUsaO9qlohudSqJNYtjtw/3kdOY0eWU=;
	b=IaU5opxR28tR3eh93u9qsAbcPkYJ1LB7RP9Vdn1Kw/+HeX9kC23SKYQ980HJlrUZMjeI
	 lIvgzbYmEVU7nsEzkPqMEXjtO0dz07oXWDSxqSsPhLNQxzA36DvKg16Zp+G8CVbHTVOLh
	 pM6760tSvz4D9tMfaN5sKoL9Xsvwl/0SkuLmom14nIvZF0OFKSntjepJUW0N7scPPVgLn
	 XIlmlsfTb9m1uqbggMy4j+V1eMBZwJXxqLA5dO2OY9LA80MZk9ugeYD1uGVNeYjGDRBUi
	 JSZctsszna2SAc6tIXtKR4FhS5pYQBm0SaK2erBOyD2rFUXn7uNlghEn87KhPv5xYbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UanFrJI1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D696C606A6AD;
	Thu, 17 Dec 2026 23:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UanFrJI1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DCD0F1F000DA;
	Thu, 17 Dec 2026 23:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551621;
	bh=WxBuIVHCX7lEeUsaO9qlohudSqJNYtjtw/3kdOY0eWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UanFrJI1nHjYBpDb3vdQG7qHTAGgpRBxaBMiaaPccE6q5+5eEiouCfatnLE/2zNVI
	 rt+VvXwfranO2CZzboX9F+aXYMamSSMgT0D/6bV+Rm5SfJIBZ8bEkKrzDSdQBCOIkb
	 u8EJxOgrNluZvX02bbyarlV286QYQp6inrtKSXQInZmFsU031ij2l82qSVe/Uotdvr
	 9MyvZKMaHUqOt2s44pvHajsO8zlgP7jbJ23Rc91Tczgr2ZDsg5D4NyQdriB8PhVn2z
	 57fC3hyJekYvX72mE5pENc0KTW6eFIta5SqAVQXRjf5UT9FvwUK6VHRi5ffciaVpvs
	 1sP2Le9DAjqWw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 38/38] selftests: trusted-keys: Exercise TPMKey policies and key recovery
Date: Fri, 18 Dec 2026 01:51:06 +0200
Message-ID: <20261217235106.2732079-39-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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

The TPM2 command tests bypass the trusted key type. Use tpm2sh 1.5.1 and
OpenSSL to create TPMKey files and load them through keyctl. Check that
the recovered key decrypts a dm-crypt volume. For example, run the
SHA-384 PolicyOR recovery case with an empty owner authorization:

  TRUSTED_KEYS_EMPTY_OWNER=1 ./validate.sh -t 0x09

Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS                                   |   1 +
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/trusted-keys/Makefile |   9 +
 .../testing/selftests/trusted-keys/common.sh  |  58 ++++++
 tools/testing/selftests/trusted-keys/config   |  12 ++
 tools/testing/selftests/trusted-keys/crypt.sh |  54 +++++
 tools/testing/selftests/trusted-keys/evm.sh   |  42 ++++
 .../selftests/trusted-keys/fixtures.sh        |  43 ++++
 tools/testing/selftests/trusted-keys/keys.sh  |  40 ++++
 .../selftests/trusted-keys/lifecycle.sh       | 103 +++++++++
 .../testing/selftests/trusted-keys/policy.sh  |  22 ++
 tools/testing/selftests/trusted-keys/tests.sh | 197 ++++++++++++++++++
 .../selftests/trusted-keys/validate.sh        |  88 ++++++++
 13 files changed, 670 insertions(+)
 create mode 100644 tools/testing/selftests/trusted-keys/Makefile
 create mode 100644 tools/testing/selftests/trusted-keys/common.sh
 create mode 100644 tools/testing/selftests/trusted-keys/config
 create mode 100644 tools/testing/selftests/trusted-keys/crypt.sh
 create mode 100644 tools/testing/selftests/trusted-keys/evm.sh
 create mode 100644 tools/testing/selftests/trusted-keys/fixtures.sh
 create mode 100644 tools/testing/selftests/trusted-keys/keys.sh
 create mode 100644 tools/testing/selftests/trusted-keys/lifecycle.sh
 create mode 100644 tools/testing/selftests/trusted-keys/policy.sh
 create mode 100644 tools/testing/selftests/trusted-keys/tests.sh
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
index 000000000000..ce4a5012326a
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+TEST_PROGS := validate.sh
+TEST_FILES := keys.sh policy.sh crypt.sh evm.sh
+TEST_FILES += common.sh fixtures.sh lifecycle.sh tests.sh
+TEST_INCLUDES := ../kselftest/ktap_helpers.sh
+
+include ../lib.mk
diff --git a/tools/testing/selftests/trusted-keys/common.sh b/tools/testing/selftests/trusted-keys/common.sh
new file mode 100644
index 000000000000..f44316e63e38
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/common.sh
@@ -0,0 +1,58 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+source "$(dirname "${BASH_SOURCE[0]}")/keys.sh" || return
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
+	if probe=$(keyctl add trusted probe 'new 32' @s 2>&1); then
+		trusted_unlink "$probe"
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
+ring_contains()
+{
+	local list
+
+	list=$(keyctl rlist @s) || return
+	[[ $list == "$1" ]]
+}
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
diff --git a/tools/testing/selftests/trusted-keys/crypt.sh b/tools/testing/selftests/trusted-keys/crypt.sh
new file mode 100644
index 000000000000..c416033ceb95
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/crypt.sh
@@ -0,0 +1,54 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+source "$(dirname "${BASH_SOURCE[0]}")/keys.sh" || return
+
+crypt_close()
+{
+	dmsetup remove "$1" || return
+	dmsetup mknodes "$1"
+}
+
+crypt_map()
+{
+	local map=$1 device=$2 sectors=$3 serial=$4 rc=0
+
+	if [[ $map =~ ^[[:alnum:]_][[:alnum:]_.-]*$ && -b $device &&
+	      $device != *[[:space:]]* && $sectors =~ ^[1-9][0-9]*$ ]]; then
+		dmsetup create "$map" --table \
+			"0 $sectors crypt aes-xts-plain64 :64:trusted:$map 0 $device 0" || rc=$?
+	else
+		rc=1
+	fi
+	if ! trusted_unlink "$serial"; then
+		((rc)) || crypt_close "$map"
+		return 1
+	fi
+	((rc == 0)) || return "$rc"
+	if ! dmsetup mknodes "$map" || [[ ! -b /dev/mapper/$map ]]; then
+		dmsetup remove "$map"
+		return 1
+	fi
+}
+
+crypt_create()
+{
+	local serial blob
+
+	serial=$(trusted_new_policy "$1" 64 "${@:4}") || return
+	if ! blob=$(trusted_export "$serial"); then
+		trusted_unlink "$serial"
+		return 1
+	fi
+	crypt_map "$1" "$2" "$3" "$serial" || return
+	printf '%s\n' "$blob"
+}
+
+crypt_unlock()
+{
+	local serial
+
+	serial=$(trusted_load "$1" "$4") || return
+	crypt_map "$1" "$2" "$3" "$serial"
+}
diff --git a/tools/testing/selftests/trusted-keys/evm.sh b/tools/testing/selftests/trusted-keys/evm.sh
new file mode 100644
index 000000000000..00e9a6810577
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/evm.sh
@@ -0,0 +1,42 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+source "$(dirname "${BASH_SOURCE[0]}")/keys.sh" || return
+
+evm_close()
+{
+	local rc=0
+
+	keyctl unlink "$2" @s || rc=$?
+	trusted_unlink "$1" || return
+	return "$rc"
+}
+
+evm_create()
+{
+	local master key sealed encrypted rc=0
+
+	master=$(trusted_new_policy "$1" 32 "${@:2}") || return
+	if ! key=$(keyctl add encrypted evm-key "new trusted:$1 32" @s); then
+		trusted_unlink "$master"
+		return 1
+	fi
+	sealed=$(trusted_export "$master") && encrypted=$(keyctl pipe "$key") || rc=$?
+	evm_close "$master" "$key" || return
+	((rc == 0)) || return "$rc"
+	printf '%s\n' "$sealed" "$encrypted"
+}
+
+evm_restore()
+{
+	local -n _keys=$1
+	local master key
+
+	master=$(trusted_load "$2" "$3") || return
+	if ! key=$(keyctl add encrypted evm-key "load $4" @s); then
+		trusted_unlink "$master"
+		return 1
+	fi
+	_keys=("$master" "$key")
+}
diff --git a/tools/testing/selftests/trusted-keys/fixtures.sh b/tools/testing/selftests/trusted-keys/fixtures.sh
new file mode 100644
index 000000000000..8838f96b0f31
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/fixtures.sh
@@ -0,0 +1,43 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+source "$(dirname "${BASH_SOURCE[0]}")/common.sh" || return
+
+signed_policy()
+(
+	local signer hash=sha256
+	local -a branches=()
+
+	signer=$(mktemp) || return
+	trap 'rm -f -- "$signer"' EXIT
+	openssl ecparam -name prime256v1 -genkey -noout -out "$signer" || return
+	if [[ $1 == alternatives ]]; then
+		hash=sha384
+		branches+=(--policy "sha256:$signer:cc(duplicate)")
+	fi
+	branches+=(--policy "sha256:$signer:cc(unseal)")
+	trusted_seal 32 40000001 "$hash" "${branches[@]}"
+)
+
+measured_policy()
+{
+	local -n measured=$1
+	local bank=/sys/class/tpm/tpm0/pcr-sha256 live='pcr(sha256:7,11)' other
+
+	[[ -r $bank/7 && -r $bank/11 ]] || skip 'SHA-256 PCR bank required'
+	if [[ $2 == direct ]]; then
+		measured=(sha256 --policy "$live")
+	else
+		printf -v other '%096d' 1
+		measured=(sha384 --policy "pcr(sha256:7,11:$other) or $live")
+	fi
+}
+
+replace_field()
+{
+	local -n _blob=$1
+
+	[[ ${#2} == "${#3}" && $_blob == *"$2"* ]] || return 1
+	_blob=${_blob/"$2"/"$3"}
+}
diff --git a/tools/testing/selftests/trusted-keys/keys.sh b/tools/testing/selftests/trusted-keys/keys.sh
new file mode 100644
index 000000000000..ef1158e36a6c
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/keys.sh
@@ -0,0 +1,40 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+source "$(dirname "${BASH_SOURCE[0]}")/policy.sh" || return
+
+trusted_new()
+{
+	local name=$1 size=$2 parent=$3 IFS=' '
+
+	shift 3 || return
+	keyctl add trusted "$name" "new $size keyhandle=$parent${*:+ $*}" @s
+}
+
+trusted_new_policy()
+{
+	local blob
+
+	blob=$(trusted_seal "$2" "${@:3}") || return
+	trusted_load "$1" "$blob"
+}
+
+trusted_export()
+{
+	keyctl pipe "$1"
+}
+
+trusted_load()
+{
+	local name=$1 blob=$2 IFS=' '
+
+	shift 2 || return
+	[[ $blob =~ ^([[:xdigit:]]{2})+$ ]] || return 1
+	keyctl add trusted "$name" "load $blob${*:+ $*}" @s
+}
+
+trusted_unlink()
+{
+	keyctl unlink "$1" @s
+}
diff --git a/tools/testing/selftests/trusted-keys/lifecycle.sh b/tools/testing/selftests/trusted-keys/lifecycle.sh
new file mode 100644
index 000000000000..fa596a861fac
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/lifecycle.sh
@@ -0,0 +1,103 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+source "$(dirname "${BASH_SOURCE[0]}")/common.sh" || return
+
+remove_consumer()
+{
+	local refcnt=/sys/module/$1/refcnt
+
+	if [[ $2 == 0 && -r $refcnt && $(<"$refcnt") == 0 ]]; then
+		rmmod "$1"
+	fi
+}
+
+reload_module()
+(
+	set -eo pipefail
+	local blob module plan action path
+	local root=/sys/module/trusted tpm=/sys/class/tpm/tpm0
+	local device='' driver='' name='' restore='' key=''
+	local -a modules=()
+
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
+
+		remove_consumer dm_crypt "$2"
+		remove_consumer encrypted_keys "$3"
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
+		[[ ${modules[0]:-} == trusted ]] || skip 'trusted.ko required'
+	fi
+
+	trap 'cleanup_modules "$?" "$key" "$driver" "$device" "$restore" "${modules[@]}"' EXIT
+	if [[ ! $restore ]]; then
+		modprobe --first-time trusted source=tpm
+	fi
+	key=$(trusted_new sealed 32 40000001)
+	blob=$(trusted_export "$key")
+	[[ ${blob,,} == 30*06066781050a0105* ]]
+	trusted_unlink "$key"
+	key=''
+	rmmod trusted
+	if [[ $1 == rebind ]]; then
+		printf '%s' "$name" >"$driver/unbind"
+		[[ ! -e $tpm ]]
+		printf '%s' "$name" >"$driver/bind"
+		[[ -d $device/driver ]]
+	fi
+	modprobe --first-time trusted source=tpm
+	key=$(trusted_load recovered "$blob")
+	ring_contains "$key"
+	trusted_unlink "$key"
+	key=''
+	ring_contains ''
+)
+
+cleanup_modules()
+{
+	local rc=$1 key=$2 driver=$3 device=$4 restore=$5 module
+	shift 5
+
+	if [[ $key ]]; then
+		trusted_unlink "$key" || rc=1
+	fi
+	if [[ $driver && ! -d $device/driver ]]; then
+		printf '%s' "${device##*/}" >"$driver/bind" || rc=1
+	fi
+	if [[ $restore && ! -d /sys/module/trusted ]]; then
+		modprobe --first-time trusted source=tpm || rc=1
+	fi
+	for module; do
+		if [[ -d /sys/module/$module ]]; then
+			rmmod "$module" || rc=1
+		fi
+	done
+	exit "$rc"
+}
diff --git a/tools/testing/selftests/trusted-keys/policy.sh b/tools/testing/selftests/trusted-keys/policy.sh
new file mode 100644
index 000000000000..e085821a36e5
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/policy.sh
@@ -0,0 +1,22 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+trusted_seal()
+(
+	set -o pipefail
+	local size=$1
+
+	shift || return
+	openssl rand "$size" |
+		tpm2sh -d /dev/tpm0 seal "$@" -I /dev/stdin |
+		openssl asn1parse -noout -out /dev/stdout |
+		xxd -p | tr -d '\n'
+)
+
+trusted_load_user()
+(
+	set -o pipefail
+	printf '%s' "$3" | xxd -r -p |
+		tpm2sh -d /dev/tpm0 load "$2" --kernel "$1"
+)
diff --git a/tools/testing/selftests/trusted-keys/tests.sh b/tools/testing/selftests/trusted-keys/tests.sh
new file mode 100644
index 000000000000..d4e080aa014d
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/tests.sh
@@ -0,0 +1,197 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+set -Eeo pipefail
+cd "$(dirname "$0")"
+case $1 in
+reload|rebind) source ./lifecycle.sh ;;
+*) source ./fixtures.sh ;;
+esac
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
+policy_roundtrip()
+{
+	local -a policy
+	local key blob other expected='' auth=''
+
+	case $1 in
+	password|authvalue)
+		auth=blobauth=test
+		blob=$(trusted_seal 32 40000001 sha256 --policy 'authvalue()' \
+			--password 74657374)
+		if [[ $1 == password ]]; then
+			replace_field blob 0202016b 0202018c
+			expected='Operation not supported'
+		fi ;;
+	authorize|alternatives)
+		need mktemp
+		blob=$(signed_policy "$1") ;;
+	mismatch)
+		measured_policy policy recovery
+		blob=$(trusted_seal 32 40000001 "${policy[@]}")
+		printf -v other '%096d' 1
+		replace_field blob "$other" "01${other:2}"
+		expected='Invalid argument' ;;
+	empty_policy)
+		blob=$(trusted_seal 32 40000001 sha256 --description test)
+		replace_field blob a4060c0474657374 a1023000a3023000 ;;
+	esac
+	if [[ $expected ]]; then
+		reject "$expected" "load $blob${auth:+ $auth}"
+	else
+		key=$(trusted_load recovered "$blob" ${auth:+"$auth"})
+		ring_contains "$key"
+		trusted_unlink "$key"
+	fi
+}
+
+crypt_roundtrip()
+(
+	local -a policy
+	local blob rc=0 targets loop='' mapped='' work map
+
+	measured_policy policy "$1"
+	need dmsetup losetup truncate dd cmp mktemp
+	[[ -c /dev/mapper/control && -c /dev/loop-control ]] || skip 'dm and loop devices required'
+	targets=$(dmsetup targets)
+	if [[ ! $targets =~ (^|$'\n')crypt[[:space:]] ]]; then
+		need modprobe
+		modprobe dm_crypt || skip 'dm-crypt required'
+	fi
+	work=$(mktemp -d)
+	map=trusted-keys-${work##*.}
+	trap 'cleanup_crypt "$?" "$mapped" "$map" "$loop" "$work"' EXIT
+	truncate -s 1M "$work/disk"
+	dd if=/dev/urandom of="$work/plain" bs=512 count=1 iflag=fullblock status=none
+	loop=$(losetup -f --show "$work/disk")
+
+	blob=$(crypt_create "$map" "$loop" 2048 40000001 "${policy[@]}")
+	mapped=1
+	dd if="$work/plain" of="/dev/mapper/$map" conv=nocreat,fsync status=none
+	crypt_close "$map"
+	mapped=''
+
+	dd if="$work/disk" of="$work/cipher" bs=512 count=1 iflag=fullblock status=none
+	cmp -s "$work/plain" "$work/cipher" || rc=$?
+	[[ $rc == 1 ]]
+	crypt_unlock "$map" "$loop" 2048 "$blob"
+	mapped=1
+	dd if="/dev/mapper/$map" of="$work/read" bs=512 count=1 iflag=fullblock status=none
+	cmp "$work/plain" "$work/read"
+)
+
+cleanup_crypt()
+{
+	local rc=$1 mapped=$2 map=$3 loop=$4 work=$5
+
+	if [[ $mapped ]]; then
+		crypt_close "$map" || rc=1
+	fi
+	if [[ $loop ]]; then
+		losetup -d "$loop" || rc=1
+	fi
+	rm -rf -- "$work" || rc=1
+	exit "$rc"
+}
+
+serial_lookup()
+{
+	local -a policy
+	local key blob result
+
+	measured_policy policy direct
+	blob=$(trusted_seal 64 40000001 "${policy[@]}")
+	ring_contains ''
+
+	keyctl link @u @s
+	key=$(trusted_load_user "serial-$$-$RANDOM" 40000001 "$blob")
+	if ! keyctl move "$key" @u @s; then
+		keyctl unlink "$key" @u
+		return 1
+	fi
+	keyctl unlink @u @s
+	ring_contains "$key"
+	keyctl setperm "$key" 0x0a000000
+	result=$(keyctl pipe "$key")
+	[[ $result == "$blob" ]]
+	if result=$(keyctl session - keyctl pipe "$key" 2>&1) ||
+	   [[ $result != *'keyctl_read_alloc: Permission denied' ]]; then
+		echo 'Expected the other session to be denied access'
+		return 1
+	fi
+	trusted_unlink "$key"
+}
+
+evm_roundtrip()
+{
+	local -a policy blobs serials
+	local name="master-$$-$RANDOM" record restored
+
+	measured_policy policy direct
+	if ! record=$(evm_create "$name" 40000001 "${policy[@]}" 2>&1); then
+		[[ $record == 'add_key: No such device' ]] && skip 'Encrypted keys required'
+		echo "$record"
+		return 1
+	fi
+	ring_contains ''
+	mapfile -t blobs <<<"$record"
+	evm_restore serials "$name" "${blobs[@]}"
+	restored=$(keyctl pipe "${serials[1]}")
+	[[ $restored == "${blobs[1]}" ]]
+	evm_close "${serials[@]}"
+}
+
+trap '(( $? == 4 )) || echo "Failed at ${BASH_SOURCE[0]}:$LINENO" >&2' ERR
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
+reload|rebind) reload_module "$@"; exit ;;
+negative_parent|padded_parent|unprivileged|keyauth) ;;
+*) need openssl xxd tr ;;
+esac
+require_tpm_keys
+case $1 in
+negative_parent) reject 'Bad message' 'load 301206066781050a010502048100000104000400' ;;
+padded_parent) reject 'Bad message' 'load 301006066781050a01050202000104000400' ;;
+unprivileged)
+	if has_cap 21; then
+		need setpriv
+		reject 'Operation not permitted' 'new 32 keyhandle=40000001' \
+			setpriv --bounding-set=-sys_admin
+	else
+		reject 'Operation not permitted' 'new 32 keyhandle=40000001'
+	fi ;;
+keyauth)
+	reject 'Invalid argument' \
+		'new 32 keyhandle=40000001 keyauth=0100000000000000000000000000000000000000' ;;
+password|authvalue|authorize|alternatives|empty_policy|mismatch) policy_roundtrip "$1" ;;
+direct|recovery)
+	source ./crypt.sh
+	crypt_roundtrip "$1" ;;
+serial) serial_lookup ;;
+evm)
+	source ./evm.sh
+	evm_roundtrip ;;
+*) exit 1 ;;
+esac
+ring_contains ''
diff --git a/tools/testing/selftests/trusted-keys/validate.sh b/tools/testing/selftests/trusted-keys/validate.sh
new file mode 100755
index 000000000000..b61622fd4b90
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/validate.sh
@@ -0,0 +1,88 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+export LC_ALL=C
+cd "$(dirname "$0")" || exit 1
+source ../kselftest/ktap_helpers.sh || exit 1
+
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
+0x0e empty_policy Unseal with empty policy and authPolicy sequences
+0x0f alternatives Skip a signed Duplicate branch in a SHA-384 policy
+0x10 serial Look up a recovered trusted key by serial in the session keyring
+0x08 direct Unlock a dm-crypt volume with PCRs 7 and 11
+0x09 recovery Unlock a dm-crypt volume via SHA-384 PolicyOR recovery
+0x0a evm Restore an encrypted EVM key under a trusted master
+0x0d rebind Recover a sealed key after rebinding the TPM driver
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
+   ! printf '1.5.1\n%s\n' "${version#tpm2sh }" | sort -VC; then
+	skip_all "tpm2sh 1.5.1 or newer required, found $version"
+fi
+[[ -c /dev/tpm0 ]] || skip_all 'TPM 2.0 required'
+keyctl session - true >/dev/null 2>&1 || skip_all 'Session keyrings required'
+
+dm_crypt=0
+encrypted_keys=0
+[[ ! -d /sys/module/dm_crypt ]] || dm_crypt=1
+[[ ! -d /sys/module/encrypted_keys ]] || encrypted_keys=1
+ktap_set_plan "${#tests[@]}"
+for test in "${tests[@]}"; do
+	read -r id name title <<<"$test"
+	log=$(keyctl session - bash tests.sh "$name" "$dm_crypt" "$encrypted_keys" 2>&1)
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

