Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554240;
	b=K3PBH2Cz767FjFYfbim8cn3BUlN07PYQ+0+4kiJPfyBZg4EQYpxnFuSzla/G6fVVN5qM
	 KmmBJx8B4OR++0fbKzg4EWI9hpvyUflGdRokjR0k29OU+BFvUDSfTJwL1l8piZ6yxYGEF
	 1SZFoLMIp58ipCFNGvPNvT2jusR1Pl2L3WbmAkLUfa0ny4bLqKiZ6eY0NgtY7hxgxfbWM
	 tWOFkdGExhd/c//AaObp/UAHDk8xZy0FWH8uXso0JzQn4lM4cOr15UUe/jDCENVN3oglW
	 5UMGYK0k7pI48BXAYB4gjOgVpZZowGGpheWv8SXDuDbgOqiZ1ER7tlCqcpke+H+9bng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e2s+c6WwNTkrldznldsOuLHlZI62jeBFNHFwJRr3cew=;
	b=EH5GdFESiy+LbnfM+9bMKeVDGNDbpqaaJBV0/aIIPyp3YUoEfZQQA0uz6uXh93afsFbj
	 9gDa8GbuMo+GXC715QGkR0oqpIeEG9uFvz21GktynDRoNIknwMFN1KL7p2XmULtlRdI74
	 HpGZhRWfrn+rRLMd8FRwuVWHYLSmsYNVTwK1cnxIKYHyHyF9rsk05Wl0TkSzeelZqqY5i
	 MqRoCkSOFMcR1UwQjxWwRuzqJS2AkW9xx+Q9nkR6ZDKgYjvgJzXbN9jIeUxS9oZwoY0yT
	 BzLDrTmXWgvuByRF+mx1QXGaEqd9wJFi3if/c+Z6ywN6dZQPGjcjMmiLe8WabWGSqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noT6TylZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C3E606A31D;
	Fri, 18 Dec 2026 00:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noT6TylZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9FB1F000DB;
	Fri, 18 Dec 2026 00:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797554240;
	bh=e2s+c6WwNTkrldznldsOuLHlZI62jeBFNHFwJRr3cew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=noT6TylZwIjUl31crC5uc9gJNjqQ1YynheWV4TdzvxLZxYrDiEuIccK6oW9RG1ns2
	 ap4cA/33u5MaR0vUwbMa1rzLxNvS7BS3Q0466a7qjMztS6Gt9susFDrw/2NzXo+ATE
	 nS5Vz3yVyEolk1+VktM7DFqQHGyfFTIszlZGEvOm4IcjXXZSAF9nbcopvE1eDn9XTD
	 llTBxA51z98C1rji8qLK/a+cVXDXsBaxAgHJ0H8eZZxBcHwzrX6zP4HCASy9knNXnP
	 KPDYX1nVNnvfUto7GfFsjfZ5r7fUJdco+ugnIWl/pOJ1My44FhSivj3eCpq6tRLYfC
	 O0VNvdqyYzsqg==
Message-ID: <sashiko-outbox-276490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 38/38] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Hannes
 Reinecke" <hare@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Jonathan Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Matthew
 Garrett" <matthewg@nvidia.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Sumit
 Garg" <sumit.garg@kernel.org>, "Jarkko Sakkinen" <jarkko.sakkinen@opinsys.fi>
In-Reply-To: <20261217235106.2732079-39-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-39-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 00:37:17 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Low] selftests: trusted-keys: missing require_tpm_keys() in
  reload_module()
- [Low] selftests: trusted-keys: dmsetup remove lacks --retry and races
  with udev
- [Low] selftests: trusted-keys: missing settings file for kselftest
  runner timeout
- [Low] selftests/trusted-keys: unguarded realpath fails in
  reload_module()
- [Low] selftests/trusted-keys: EXIT traps omit INT/TERM and leak state
  on signal
- [Low] selftests/trusted-keys: evm_roundtrip() fails on EOPNOTSUPP
- [Low] selftests/trusted-keys: evm_roundtrip() does not load
  encrypted_keys module
- [Low] selftests/trusted-keys: incomplete CAP_SYS_ADMIN drop in
  unprivileged test
- [Low] selftests/trusted-keys: validate.sh omits TPM 2.0 version check
- [Low] selftests/trusted-keys: hardcoded tpm0 paths break after TPM
  driver rebind
--

commit 6fd2ebc3252bebf186d63737a928576532625563
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

selftests: trusted-keys: Exercise TPMKey policies and key recovery

This commit adds a trusted-keys kselftest suite under
tools/testing/selftests/trusted-keys/ that uses tpm2sh, OpenSSL, and keyctl
to exercise TPMKey policies, dm-crypt and EVM key recovery, and trusted.ko
reload and TPM driver rebind flows.

Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.ca=
mel@HansenPartnership.com/

> diff --git a/tools/testing/selftests/trusted-keys/Makefile b/tools/testin=
g/selftests/trusted-keys/Makefile
> new file mode 100644
> index 0000000000000..ce4a5012326a9
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/Makefile
> @@ -0,0 +1,9 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +# Copyright (C) 2026 Opinsys Oy
> +
> +TEST_PROGS :=3D validate.sh

[Severity: Low]
Should this directory include a settings file to raise the kselftest runner
timeout?

tools/testing/selftests/kselftest/runner.sh defaults to a 45-second timeout
per TEST_PROGS entry unless overridden by a settings file.  Running all 16
sequential subtests in validate.sh performs repeated TPM2_CreatePrimary and
salted HMAC session operations under the owner hierarchy, which can exceed
45 seconds on discrete hardware TPMs and cause the runner to kill the suite
with a timeout (tools/testing/selftests/tpm2/settings sets timeout=3D600 for
the same reason).

[ ... ]

> diff --git a/tools/testing/selftests/trusted-keys/crypt.sh b/tools/testin=
g/selftests/trusted-keys/crypt.sh
> new file mode 100644
> index 0000000000000..c416033ceb95b
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/crypt.sh
> @@ -0,0 +1,54 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0-only
> +# Copyright (C) 2026 Opinsys Oy
> +
> +source "$(dirname "${BASH_SOURCE[0]}")/keys.sh" || return
> +
> +crypt_close()
> +{
> +	dmsetup remove "$1" || return
> +	dmsetup mknodes "$1"
> +}

[Severity: Low]
Can dmsetup remove fail with EBUSY here when udev probes the newly created
or written dm-crypt device?

crypt_roundtrip() closes /dev/mapper/$map right after writing with dd and
immediately calls crypt_close(), and crypt_map() also calls dmsetup remove
without --retry on its error path:

tests.sh (crypt_roundtrip)        udevd
dd ... of=3D/dev/mapper/$map
  close(/dev/mapper/$map)
                                  IN_CLOSE_WRITE -> blkid opens /dev/dm-N
crypt_close "$map"
  dmsetup remove "$map"           <-- -EBUSY (dm_open_count > 0)

Under set -e, the transient EBUSY fails the dm-crypt tests and can also
cause cleanup_crypt() to fail, leaving the dm-crypt mapping and loop device
attached.  Passing --retry to dmsetup remove in crypt_close() and
crypt_map() avoids the race.

[ ... ]

> diff --git a/tools/testing/selftests/trusted-keys/lifecycle.sh b/tools/te=
sting/selftests/trusted-keys/lifecycle.sh
> new file mode 100644
> index 0000000000000..fa596a861fac5
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/lifecycle.sh
> @@ -0,0 +1,103 @@

[ ... ]

> +	if [[ $1 =3D=3D rebind ]]; then
> +		[[ -r /sys/class/dmi/id/sys_vendor && $(</sys/class/dmi/id/sys_vendor)=
 =3D=3D QEMU ]] ||
> +			skip 'QEMU guest required for TPM rebind'
> +		need realpath
> +		device=3D$(realpath "$tpm/device")
> +		driver=3D$(realpath "$device/driver")
> +		name=3D${device##*/}
> +		[[ -w $driver/bind && -w $driver/unbind ]] || skip 'TPM driver control=
s required'

[Severity: Low]
Will realpath abort reload_module() with a failure instead of skipping when
$tpm/device or $device/driver does not exist?

reload_module() runs under set -eo pipefail, and not every TPM device has a
parent device or driver symlink (for example, tpm_vtpm_proxy passes a NULL
parent to tpm_chip_alloc()).  When those symlinks are absent, realpath exits
non-zero before reaching the skip guard.

Guarding the realpath calls (or checking [[ -e $tpm/device/driver ]] first)
with || skip 'TPM driver controls required' keeps the intended skip
behavior.

[ ... ]

> +	trap 'cleanup_modules "$?" "$key" "$driver" "$device" "$restore" "${mod=
ules[@]}"' EXIT

[Severity: Low]
Does trapping only EXIT leave system state dirty if the test receives
SIGTERM or SIGINT?

In bash, an EXIT trap does not run when the shell terminates on an uncaught
signal, and kselftest's runner.sh sends SIGTERM on timeout.  If a signal
arrives mid-test, cleanup_modules() is skipped and can leave the TPM driver
unbound or trusted.ko unloaded.

The same EXIT-only trap pattern in crypt_roundtrip() in tests.sh and
signed_policy() in fixtures.sh can leak an active dm-crypt mapping, loop
device, or temporary key file on SIGTERM or SIGINT.  Adding INT and TERM
traps that exit cleanly ensures the existing EXIT cleanup handlers run.

> +	if [[ ! $restore ]]; then
> +		modprobe --first-time trusted source=3Dtpm
> +	fi
> +	key=3D$(trusted_new sealed 32 40000001)

[Severity: Low]
Should reload_module() call require_tpm_keys() after loading trusted.ko in
the unloaded-module branch?

The reload and rebind cases in tests.sh exit before the top-level
require_tpm_keys() check, and reload_module() only calls require_tpm_keys()
when /sys/module/trusted already exists.  In init_trusted(), modprobe
trusted source=3Dtpm still exits 0 without registering key_type_trusted when
CONFIG_TRUSTED_KEYS_TPM is disabled or no TPM device binds.

Without require_tpm_keys() here, trusted_new() fails with status 1 instead
of skipping when the TPM 2.0 trusted-key backend is unavailable.

[ ... ]

> diff --git a/tools/testing/selftests/trusted-keys/tests.sh b/tools/testin=
g/selftests/trusted-keys/tests.sh
> new file mode 100644
> index 0000000000000..d4e080aa014d4
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/tests.sh
> @@ -0,0 +1,197 @@

[ ... ]

> +evm_roundtrip()
> +{
> +	local -a policy blobs serials
> +	local name=3D"master-$$-$RANDOM" record restored
> +
> +	measured_policy policy direct
> +	if ! record=3D$(evm_create "$name" 40000001 "${policy[@]}" 2>&1); then
> +		[[ $record =3D=3D 'add_key: No such device' ]] && skip 'Encrypted keys=
 required'
> +		echo "$record"
> +		return 1
> +	fi

[Severity: Low]
Will evm_roundtrip() fail instead of skipping when CONFIG_ENCRYPTED_KEYS=3Dy
and CONFIG_TRUSTED_KEYS=3Dm?

In that configuration, request_trusted_key() in
security/keys/encrypted-keys/encrypted.h is a stub returning -EOPNOTSUPP.
evm_create() succeeds in adding the encrypted key, then keyctl pipe fails
with "keyctl_read_alloc: Operation not supported", which does not match the
"add_key: No such device" skip check and causes test 0x0a to fail.

[Severity: Low]
Should evm_roundtrip() load encrypted_keys with modprobe before skipping on
"add_key: No such device"?

add_key does not auto-load unregistered key type modules, so when
CONFIG_ENCRYPTED_KEYS=3Dm and encrypted_keys.ko is not already loaded, runn=
ing
./validate.sh -t 0x0a standalone (or when 0x08 direct skips) spuriously
skips instead of running.  In a full run it only works by accident because
crypt_roundtrip() loads dm_crypt, which pulls in encrypted_keys.ko.

[ ... ]

> +unprivileged)
> +	if has_cap 21; then
> +		need setpriv
> +		reject 'Operation not permitted' 'new 32 keyhandle=3D40000001' \
> +			setpriv --bounding-set=3D-sys_admin
> +	else
> +		reject 'Operation not permitted' 'new 32 keyhandle=3D40000001'
> +	fi ;;

[Severity: Low]
Is dropping CAP_SYS_ADMIN only from the bounding set sufficient for the
unprivileged test?

In security/commoncap.c, handle_privileged_root() and
cap_bprm_creds_from_file() still preserve CAP_SYS_ADMIN across execve when
it is present in the inheritable or ambient sets, so keyctl can keep
CAP_SYS_ADMIN and cause add_key to succeed instead of returning EPERM.

Also, PR_CAPBSET_DROP requires CAP_SETPCAP; if the caller holds
CAP_SYS_ADMIN without CAP_SETPCAP, setpriv itself fails with EPERM.
Passing --inh-caps=3D-sys_admin --ambient-caps=3D-sys_admin alongside
--bounding-set=3D-sys_admin (and checking CAP_SETPCAP) handles both cases.

[ ... ]

> diff --git a/tools/testing/selftests/trusted-keys/validate.sh b/tools/tes=
ting/selftests/trusted-keys/validate.sh
> new file mode 100755
> index 0000000000000..b61622fd4b90c
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/validate.sh
> @@ -0,0 +1,88 @@

[ ... ]

> +[[ -c /dev/tpm0 ]] || skip_all 'TPM 2.0 required'

[Severity: Low]
Should validate.sh verify /sys/class/tpm/tpm0/tpm_version_major equals 2
rather than only checking for /dev/tpm0?

TPM 1.2 devices also expose /dev/tpm0.  On a TPM 1.2 chip, omitting
keyhandle=3D in require_tpm_keys() defaults to SRKHANDLE and attempts
key_seal(), which fails with a non-EINVAL error (such as EPERM or EIO) on
an unowned or disabled TPM 1.2 instead of skipping cleanly.

[Severity: Low]
Do the hardcoded /dev/tpm0 and /sys/class/tpm/tpm0 paths break subsequent
runs after test 0x0d rebind?

On driver unbind, tpm_del_char_device() keeps dev_nums_idr slot 0 reserved
until all chip->dev references drop.  With CONFIG_IMA=3Dy, ima_init() holds=
 a
permanent reference via tpm_default_chip(), so rebinding allocates tpm1 and
leaves /dev/tpm0 absent.

Because validate.sh, policy.sh, fixtures.sh, and lifecycle.sh all hardcode
tpm0, every later validate.sh run skips all tests with "TPM 2.0 required".
Discovering the active TPM under /sys/class/tpm/tpm* avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217235106.2732=
079-1-jarkko@kernel.org?part=3D38
