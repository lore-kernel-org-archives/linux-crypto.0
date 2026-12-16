Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458865;
	b=BQvaOJ4dqP9FS26BWJcKPklQbbK4MKxcXBt66bQMmAmgGaxSkRD4ELcujXnKTeMIGcU+
	 2RVxkr3vKHbCAb8F11CBItkg2ciyBX22u4z9pqV8HNMOdJI2M5cPyxtt5eaXIpjp30u0K
	 bMhnvKM7PYkau1DMjoi9I0xzNlHOHso1yNbj+QOvGoxFP7Cst5jbbUE6ng2wChtY2BKjv
	 q36Iv3s5uxkTHza6UI8AolU98H799XPEqa7kjjbDL7rVPErsM26F1aRrNtJ00p91KdBEn
	 sT0Now7nzDd5psZpIP5C6J8yXVwlubdh7ng9z1CKkx8wyesMXhVlaBpJKIqBC1ilU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rASB7Auu1Zdw0DLoCmQlf5E7VMHEtzNHhO2rd7PB8UQ=;
	b=KqtmRjteZhykG5HSb31MPYgdONR9pMLJEreZIGhc5BEtXqvKwgTKNq9eFgKUMT6Fgju8
	 09vqGU66mInCI4XA2zMNCY9qojJD8jwsuhJbop4M1PJQEpCFCw13Dzs36qNUtqAEnnm++
	 XIm96Jb+ilHVx8eNBvKcCar+GhVxkMsWDLa+vvNOazniLf5HinLL6o2C9xh6hbtmZw/LZ
	 nLyiT2ERFd9hIVuvFdNauaXmJUoa3W/AaOu+0yY/0rvUzKXSg13AFdodMjbgYriW28Bnv
	 IVrco6hq1BKZ3pICOfykjRvoY3qVdwS88j8s7p3WvaI/heB4LcoLhhN2J80daBcEDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNwNHj4J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93744606A329;
	Wed, 16 Dec 2026 22:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNwNHj4J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4A31F00936;
	Wed, 16 Dec 2026 22:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458865;
	bh=rASB7Auu1Zdw0DLoCmQlf5E7VMHEtzNHhO2rd7PB8UQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iNwNHj4J1u7WjnOeFdaEMLAOqkscQ39sFKt8tCQTIr6faiJl+59VjaohJ4vKjr1xE
	 oVfL9ZeFr5VGwpkHRQKLKMst999WeTHvGvYfw/hjqnBzTZxFoT558DcoqlYRZ6Bp+o
	 0Z4QizLODOhUzeB1kV/TouxqJ8lTkFx1DnGoZ/iQlMtyj2B8y0/T259pGjU1Gxf/1t
	 gdgAmOL5V9SmY6cAnVeoB92alyE+0l+FdOVxA/P5+p7phrkyXG+rDclgJhVyCEVcJ7
	 3bKFVeE/2GckSDaScb80KVEzTCs3lVMYdMeDKb01ucGkaN6LHlgAQJS0mMix1VtgXN
	 eDYTjaz9lol+Q==
Message-ID: <sashiko-outbox-274088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 37/37] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 A. Donenfeld" <Jason@zx2c4.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Randy Dunlap" <rdunlap@infradead.org>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "sigma star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit
 Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261216210111.2704474-38-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-38-jarkko@kernel.org>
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
Date: Wed, 16 Dec 2026 22:07:43 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests: trusted-keys: policy.c requires OpenSSL 3.0+ APIs
- [Medium] selftests: trusted-keys: DM_DEV_REMOVE races with udev in
  volume_io()
- [Low] selftests: trusted-keys: -Wsign-compare warnings under -Wextra
- [Low] selftests: trusted-keys: dm-crypt tests fail instead of skipping
- [Low] selftests: trusted-keys: missing CAP_SYS_ADMIN skip in
  validate.c
- [Low] selftests/trusted-keys: require_modular_tpm() depends on kernel
  config files
- [Low] selftests/trusted-keys: rebind_tpm() hardcodes
  /sys/class/tpm/tpm0 path
- [Low] selftests/trusted-keys: private harness APIs and result macro
  interposition
- [Low] selftests/trusted-keys: hand-rolled argv pre-scan mishandles -c,
  -h, and -l
--

commit 9198bdd94757402633ce97c93de47e571c0ae9b7
Author: Jarkko Sakkinen <jarkko@kernel.org>

selftests: trusted-keys: Exercise TPMKey policies and key recovery

This commit adds a trusted-keys selftest suite covering TPMKey parent handle
validation, PolicyAuthValue, PolicyAuthorize, and PolicyOR policies, as well
as dm-crypt, EVM, module reload, and TPM driver rebind roundtrips.

Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.ca=
mel@HansenPartnership.com/

[ ... ]

> diff --git a/tools/testing/selftests/trusted-keys/dm-crypt.c b/tools/test=
ing/selftests/trusted-keys/dm-crypt.c
> new file mode 100644
> index 0000000000000..e29187f9ef44b
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/dm-crypt.c

[ ... ]

> +	n =3D pread(fd, readback, sizeof(readback), 0);
> +	if (n !=3D sizeof(readback))
> +		return n < 0 ? -errno : -EIO;

[Severity: Low]
Does comparing signed ssize_t n with unsigned sizeof(readback) trigger
-Wsign-compare under the -Wextra flag set in the Makefile?

The same signed/unsigned comparison also appears in crypt_roundtrip()
(n !=3D sizeof(vol.sector)) and validate.c:check_keyring() (n !=3D sizeof(i=
d)),
which breaks selftest builds with USERCFLAGS=3D-Werror.

[ ... ]

> +	error->operation =3D "load dm-crypt table";
> +	rc =3D dm_load_crypt(vol);
> +	if (!rc) {
> +		error->operation =3D "activate dm-crypt mapping";
> +		rc =3D dm_ioctl(vol->dm, DM_DEV_SUSPEND, vol->name, dev);
> +	}

[Severity: Low]
Can tests 0x08 and 0x09 fail instead of skipping when CONFIG_DM_CRYPT,
CONFIG_CRYPTO_XTS, or CONFIG_CRYPTO_AES is disabled?

When /dev/mapper/control and /dev/loop-control exist, open_control() succee=
ds
and dm_load_crypt() returns -EINVAL if the crypt target is absent
(dm_table_add_target()) or -ENOENT if xts(aes) is unavailable
(crypt_alloc_tfms()). Because error->unavailable stays false, check_key()
reports KSFT_FAIL instead of KSFT_SKIP. Probing DM_LIST_VERSIONS or marking
missing target and cipher errors as unavailable would skip cleanly.

[ ... ]

> +remove:
> +	ret =3D dm_ioctl(vol->dm, DM_DEV_REMOVE, vol->name, NULL);
> +	return key_cleanup(error, rc, "remove dm-crypt mapping", ret);

[Severity: Medium]
Can DM_DEV_REMOVE race with udevd or blkid probing the newly activated or
written /dev/dm-N device and fail with a spurious -EBUSY?

dm_ioctl() sets DM_DEFERRED_REMOVE on DM_DEV_REMOVE and immediately converts
a returned DM_DEFERRED_REMOVE flag into -EBUSY with no retry loop:

volume_io()                       udevd / blkid
dm_ioctl(..., DM_DEV_SUSPEND)
  do_resume() -> KOBJ_CHANGE
open("/dev/dm-N", O_RDWR)
pwrite() / close()                open("/dev/dm-N", ...)
dm_ioctl(..., DM_DEV_REMOVE)
  dm_lock_for_deletion()
    dm_open_count(md) !=3D 0        <-- sets DM_DEFERRED_REMOVE
  dm.flags & DM_DEFERRED_REMOVE   <-- returns -EBUSY

Retrying DM_DEV_REMOVE on -EBUSY or synchronizing with udev before teardown
would avoid flaky failures in tests 0x08 and 0x09.

[ ... ]

> diff --git a/tools/testing/selftests/trusted-keys/keys.h b/tools/testing/=
selftests/trusted-keys/keys.h
> new file mode 100644
> index 0000000000000..9298f17fa3cd5
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/keys.h

[ ... ]

> +static inline int seal_key(const char *name, const char *payload, struct=
 key_error *error)
> +{
> +	int id;
> +
> +	error->operation =3D "seal trusted key";
> +	id =3D add_key("trusted", name, payload);
> +	error->unavailable =3D id =3D=3D -ENODEV || id =3D=3D -ENOKEY;
> +	return id;
> +}

[Severity: Low]
Should unprivileged runs skip when sealing under a hierarchy parent returns
-EPERM?

tpm2_prepare_parent() requires CAP_SYS_ADMIN for permanent hierarchy handles
such as 0x40000001 and returns -EPERM otherwise. Because neither seal_key()
nor validate.c:run_test() treats missing CAP_SYS_ADMIN as unavailable, tests
0x05 through 0x07, 0x0a, and 0x0b (as well as 0x0c and 0x0d under
TRUSTED_KEYS_TEST_VM=3D1) fail with EPERM instead of skipping when run with=
out
CAP_SYS_ADMIN.

> diff --git a/tools/testing/selftests/trusted-keys/lifecycle.c b/tools/tes=
ting/selftests/trusted-keys/lifecycle.c
> new file mode 100644
> index 0000000000000..c81135361f533
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/lifecycle.c

[ ... ]

> +	config =3D popen("if test -r /proc/config.gz; then zcat /proc/config.gz=
; "
> +		       "else cat /boot/config-$(uname -r); fi", "r");

[Severity: Low]
Does require_modular_tpm() unnecessarily skip tests 0x0c and 0x0d in minimal
test VMs that lack /proc/config.gz and /boot/config-$(uname -r)?

CONFIG_IKCONFIG_PROC is disabled in defconfig and omitted from
tools/testing/selftests/trusted-keys/config, so the shell command fails and
pclose() turns it into a misleading -EIO skip even when CONFIG_TRUSTED_KEYS=
=3Dm,
CONFIG_TRUSTED_KEYS_TPM=3Dy, and CONFIG_MODULE_UNLOAD=3Dy are enabled. Prob=
ing
runtime state via /sys/module/trusted/refcnt, modprobe, and add_key() would
avoid depending on kernel config files.

[ ... ]

> +	rc =3D key_cleanup(error, rc, "bind TPM driver", write_device(bind, nam=
e));
> +	if (!rc && access(TPM "/device/driver", F_OK)) {
> +		error->operation =3D "find rebound TPM";
> +		rc =3D -errno;
> +	}

[Severity: Low]
Can rebind_tpm() fail with -ENOENT after a successful rebind if the rebound
TPM is assigned a minor number other than 0?

tpm_del_char_device() leaves dev_num 0 reserved in dev_nums_idr until
tpm_dev_release() drops the final reference to the old chip->dev:

rebind_tpm()                      concurrent opener (e.g., udevd)
                                  open("/dev/tpm0") -> holds chip->dev ref
write(unbind, name)
  tpm_del_char_device()
    idr_replace(..., NULL, 0)     <-- slot 0 stays reserved until release
write(bind, name)
  tpm_chip_alloc()
    idr_alloc(...) -> dev_num 1   <-- registers /sys/class/tpm/tpm1
access("/sys/class/tpm/tpm0/device/driver")  <-- fails with -ENOENT

Checking the driver symlink under the already-resolved device path instead =
of
hardcoding /sys/class/tpm/tpm0 avoids this failure.

[ ... ]

> diff --git a/tools/testing/selftests/trusted-keys/policy.c b/tools/testin=
g/selftests/trusted-keys/policy.c
> new file mode 100644
> index 0000000000000..5aeca432ef181
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/policy.c

[ ... ]

> +	error->operation =3D "decode TPMKey";
> +	if (!OPENSSL_hexstr2buf_ex(der, sizeof(der), &len, payload, 0))
> +		return -EBADMSG;

[Severity: Medium]
Does policy.c break default kselftest builds on hosts with OpenSSL older
than 3.0?

tools/testing/selftests/Makefile adds trusted-keys unconditionally to
TARGETS, while Documentation/process/changes.rst specifies OpenSSL/libcrypto
1.0.0 as the minimum supported version. policy.c uses OPENSSL_hexstr2buf_ex=
()
and OPENSSL_buf2hexstr_ex() (OpenSSL 3.0+) as well as
DEFINE_SPECIAL_STACK_OF() and ASN1_EXP_EMBED() with UINT32 (OpenSSL 1.1.0+),
and kselftest_deps.sh only checks linking an empty main() against -lcrypto.
Using local hex helpers or gating the target on the OpenSSL version in the
Makefile would avoid breaking older supported build hosts.

[ ... ]

> diff --git a/tools/testing/selftests/trusted-keys/validate.c b/tools/test=
ing/selftests/trusted-keys/validate.c
> new file mode 100644
> index 0000000000000..19f2292df38c0
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/validate.c

[ ... ]

> +/* Decorate the final KTAP result, including setup failures and timeouts=
. */
> +#define ksft_test_result_code(code, name, ...) \
> +	do { \
> +		int status =3D (code); \
> +		ksft_test_result_code(status, result_name(name, status), __VA_ARGS__);=
 \
> +	} while (0)
> +#include "../kselftest_harness.h"
> +#undef ksft_test_result_code

[Severity: Low]
Does interposing ksft_test_result_code() break consistency with
kselftest_harness.h logs and -r filtering?

result_name() strips the fixture prefix from the KTAP result line, while
__run_test() prints # RUN and # OK using fixture.name and test_enabled()
matches -r against fixture.name. main() also populates private struct
__test_metadata fields and calls internal __register_fixture() and
__register_test() helpers directly instead of using FIXTURE()/TEST_F(), whi=
ch
no other in-tree selftest does and makes validate.c fragile against harness
changes.

[ ... ]

> +	bool list =3D argc =3D=3D 2 && !strcmp(argv[1], "-l");
> +	unsigned int i;
> +	int arg;
> +
> +	for (arg =3D 1; arg < argc; arg++) {
> +		if (!strcmp(argv[arg], "-c"))
> +			argv[arg] =3D "-f";
> +		else if (!strcmp(argv[arg], "-h"))
> +			fprintf(stderr, "\t-c keyword  run category (see -l)\n");
> +	}

[Severity: Low]
Can this hand-rolled argv scan mishandle -c, -h, and -l when combined with
standard kselftest harness flags?

Because test_harness_argv_check() parses options with getopt(), attached or
bundled forms such as -cpolicy or -dc policy are not rewritten and fail as
unknown options. The loop also does not stop at -- or skip option arguments
(so -t -c or -- -c gets rewritten to -f), prints the -c help line before
Usage on -h, and falls through to test_harness_list_tests() (different form=
at
and KSFT_SKIP exit status) when -l is combined with another flag like -d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210111.2704=
474-1-jarkko@kernel.org?part=3D37
