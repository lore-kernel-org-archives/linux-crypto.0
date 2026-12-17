Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467666;
	b=Xpa2k9Id0H6g0x7A1fG5f155tW0WzlFSJ/UuU7idM1QwDn5Fqo3YcC3FQrmXVttPnd/s
	 NDLLTyRGAAx/V6TVvTSpG9IZQTE4/nzAduqjgwLn6/Gr3pLgBr/eiB797bEqE95yIoy/7
	 ThlI9m7PqXJ2weaaAl9zB8Wl7AWHH0ifdVKn137AB7qo8IxD7LqGVzum22tCgCNaXrdUG
	 obZp9Ubxds0KIgCngo0p2mDXDI1+Mp5wP6ysLfELEVqpK4kkrouQFAD6jxoHAjDKQ7rPQ
	 ydJ1Jka72ygWBZV1MFFk7yzr1a4UomWdqqJ0EmGn4nY1TPkK9fsY1XeH75FOzQnRsLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VkQd8PFARuR+shKY/qlPYW6/2A8N81phNWV2BfWCX/w=;
	b=4/XYwVrUboMmrLbS9lQ3EF5WnWHGPY6N4rjLRi+h5Ve1IxRb/ohkhtlyNTXO+5gAD5Za
	 i0HVlhKnvwrh5kqJHFvJ4vvyWeFrqC3UPT8ent7iwjyHbhZK3kkmQ0pzXRbDqTfjClSEI
	 a55+j1uYdhpRLJK4+6hSdDMEdFWuPteX1HGi4m6zb2mbz3TtU+l+lXUMJx/uqvZRTvQ5e
	 M7gJ+65WSW8kFRmxZTL1olsebMOVXCxRk3dgSPFTs4088/w+edbgwED1QBPclgzHJKTk5
	 YDGj+A8fLR6vUxCBQgOnrDjP3rU4l7QxApOGgxMG/p3fnMCVyUC1caLHaf4m7o8quVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITEcSyiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C04606A31D;
	Thu, 17 Dec 2026 00:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITEcSyiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18171F00936;
	Thu, 17 Dec 2026 00:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467666;
	bh=VkQd8PFARuR+shKY/qlPYW6/2A8N81phNWV2BfWCX/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ITEcSyiGidIP9c5aPAkb0R/Qf/EJTzRgBD6g+RaYvQCLVtqI7+imAIEfndWXmUiSO
	 6snntf0U/Myt9KuA7VlS+O61Ejnk2fTvqo7PzhbygnTfq/9JhZlD1asdjtyNLCL+eP
	 i1eC8YaM5nQ2phfruG/365AavOZmASeQh6Mg/N11HbDbcHTzBQiemUDtTyc9vags/q
	 UWWdl9Qw9En5ABeStCehTkpo/z431KYv9laIOR7v98mZmz5zUzJItZnt+Ir1dvjTnz
	 umjwZpvhxQ88G5lFZp8XlWZ69FWNO5E/rIY8Wh6xvt2pWKcujjdMVqww/WqxBpTjrj
	 qcJOPnY4fDCcg==
Message-ID: <sashiko-outbox-274265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 37/37] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: "Jarkko Sakkinen" <jarkko.sakkinen@opinsys.fi>, linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Hannes
 Reinecke" <hare@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Jonathan Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Paul Moore" <paul@paul-moore.com>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "sigma
 star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261217000802.3450604-38-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <20261217000802.3450604-38-jarkko@kernel.org>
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
Date: Thu, 17 Dec 2026 00:34:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/trusted-keys: HAVE_OPENSSL3 probe omits link check
  against libcrypto
- [Medium] selftests: trusted-keys: dm_crypt fixture pins trusted.ko
  before lifecycle
- [Low] selftests/trusted-keys: config enables DM_CRYPT without
  CONFIG_MD
- [Low] selftests: trusted-keys: recover_key() fails on preloaded
  non-TPM source
- [Low] selftests: trusted-keys: hardcoded tpm0 paths break after
  rebind_tpm()
--

commit 0da701c83ec29a7468ba74746c5e58a2cceacf67
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

selftests: trusted-keys: Exercise TPMKey policies and key recovery

This commit adds a trusted-keys selftest exercising TPMKey policies,
dm-crypt and EVM key recovery, and modular trusted-keys and TPM driver
lifecycle recovery.

Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.ca=
mel@HansenPartnership.com/

> diff --git a/tools/testing/selftests/trusted-keys/Makefile b/tools/testin=
g/selftests/trusted-keys/Makefile
> new file mode 100644
> index 0000000000000..3ea62ed734830
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/Makefile
> @@ -0,0 +1,17 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +# Copyright (C) 2026 Opinsys Oy
> +
> +CFLAGS +=3D -Wall -Wextra $(KHDR_INCLUDES)
> +LDLIBS +=3D -lcrypto
> +
> +# Use the target headers selected by lib.mk, including for cross builds.
> +HAVE_OPENSSL3 =3D $(shell $(CC) $(CPPFLAGS) $(CFLAGS) $(USERCFLAGS) \
> +	-include openssl/crypto.h -E -x c /dev/null 2>/dev/null | \
> +	grep -w OPENSSL_hexstr2buf_ex)
> +TEST_GEN_PROGS =3D $(if $(HAVE_OPENSSL3),validate,\
> +	$(warning Skipping trusted-keys: OpenSSL 3.0+ required))

[Severity: Medium]
Does HAVE_OPENSSL3 need to test linking against libcrypto, not just
preprocessing?

In lib.mk, LLVM cross builds (such as LLVM=3D1 ARCH=3Darm64) pass --target
without --sysroot, so host OpenSSL 3 headers can satisfy the -E probe even
when target libcrypto is absent, causing the link step for validate to fail
instead of skipping cleanly.  In addition, dropping validate from
TEST_GEN_PROGS without setting EXTRA_CLEAN means make clean leaves a stale
$(OUTPUT)/validate binary behind on hosts without OpenSSL 3.  A
compile-and-link probe using LDFLAGS, USERLDFLAGS, and LDLIBS, plus adding
$(OUTPUT)/validate to EXTRA_CLEAN, would avoid both issues.

> diff --git a/tools/testing/selftests/trusted-keys/config b/tools/testing/=
selftests/trusted-keys/config
> new file mode 100644
> index 0000000000000..2aed621892049
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/config
> @@ -0,0 +1,11 @@
> +CONFIG_BLK_DEV_DM=3Dy
> +CONFIG_BLK_DEV_LOOP=3Dy
> +CONFIG_CRYPTO_AES=3Dy
> +CONFIG_CRYPTO_XTS=3Dy
> +CONFIG_DM_CRYPT=3Dy

[Severity: Low]
Does this config fragment also need CONFIG_MD=3Dy?

In drivers/md/Kconfig, both BLK_DEV_DM and DM_CRYPT are enclosed in if MD,
which has no default y.  Merging this fragment onto a minimal config without
CONFIG_MD (such as kvm_guest.config) silently drops CONFIG_BLK_DEV_DM and
CONFIG_DM_CRYPT, causing the dm-crypt tests to skip.

> diff --git a/tools/testing/selftests/trusted-keys/lifecycle.c b/tools/tes=
ting/selftests/trusted-keys/lifecycle.c
> new file mode 100644
> index 0000000000000..fea87c6cfec75
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/lifecycle.c

[ ... ]

> +	/* The rebound chip need not regain its old TPM number. */
> +	if (!rc && access(driver, F_OK)) {
> +		error->operation =3D "find rebound TPM";
> +		rc =3D -errno;
> +	}

[Severity: Low]
Will the hardcoded tpm0 and /dev/tpmrm0 paths break subsequent runs once
rebind_tpm() shifts the chip to a new device number?

When CONFIG_IMA=3Dy, ima_init() holds a permanent reference to tpm0's
chip->dev, so tpm_del_char_device() leaves dev_nums_idr slot 0 reserved on
unbind and rebinding allocates tpm1.  Because validate.c checks /dev/tpmrm0,
policy.c reads /sys/class/tpm/tpm0/pcr-sha256/, and lifecycle.c uses
/sys/class/tpm/tpm0, any later invocation of validate skips all tests with
ENOENT.  Discovering the active TPM under /sys/class/tpm/tpm* would handle
the shifted device number.

[ ... ]

> +	/* A previously loaded module may be using a different trust source. */
> +	error->operation =3D "check TPMKey sealed data OID";
> +	if (!strstr(load + prefix, SEALED_DATA))
> +		return -EBADMSG;

[Severity: Low]
Should this set error->unavailable when trusted.ko was already loaded with a
non-TPM trust source?

When was_loaded is true, lifecycle_roundtrip() cannot read the active source
module parameter (it has mode 0), and non-TPM backends such as TEE or CAAM
ignore the TPM options and produce a non-TPMKey blob.  Returning -EBADMSG
with error->unavailable left false makes check_key() report a hard test
failure instead of skipping for a missing prerequisite.

> diff --git a/tools/testing/selftests/trusted-keys/validate.c b/tools/test=
ing/selftests/trusted-keys/validate.c
> new file mode 100644
> index 0000000000000..183982e72cae8
> --- /dev/null
> +++ b/tools/testing/selftests/trusted-keys/validate.c

[ ... ]

> +FIXTURE(dm_crypt) { int ring; };
> +FIXTURE_SETUP(dm_crypt) {}
> +FIXTURE_TEARDOWN(dm_crypt) { clear_keyring(_metadata, self->ring); }
> +
> +FIXTURE(evm) { int ring; };
> +FIXTURE_SETUP(evm) {}
> +FIXTURE_TEARDOWN(evm) { clear_keyring(_metadata, self->ring); }
> +
> +FIXTURE(lifecycle) { int ring; };

[Severity: Medium]
Can declaring FIXTURE(dm_crypt) before FIXTURE(lifecycle) cause both
lifecycle tests to skip with EBUSY in a full run?

kselftest_harness runs fixtures in declaration order.  When
CONFIG_TRUSTED_KEYS=3Dm and CONFIG_DM_CRYPT=3Dm, crypt_roundtrip() issues
DM_GET_TARGET_VERSION for "crypt", which autoloads dm_crypt.ko via
dm_get_target_type() and leaves it loaded.  Because dm_crypt.ko references
key_type_trusted, /sys/module/trusted/refcnt stays nonzero and
lifecycle_roundtrip() then skips lifecycle.0x0c and lifecycle.0x0d with
EBUSY.  Declaring FIXTURE(lifecycle) before FIXTURE(dm_crypt) would avoid
dm_crypt pinning trusted.ko.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217000802.3450=
604-1-jarkko@kernel.org?part=3D37
