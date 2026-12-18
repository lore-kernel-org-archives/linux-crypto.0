Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553453;
	b=N40scW8CMIIe0VH2s2cupSKFOmb3rdJANGKDqXO1Q0e8ee6RF6z7XJfLSdnKgSPVxmL8
	 kkz7fcHalVekTuicrIUzxjvxKxbtWYN9wJJxA2SEYPWyjn69E7tk9qUQKgbRxI2mmhlYO
	 EXeFG+a1v5AfI3BdVVNu8hQID8BkhcD8WaYbs1SdiusrZCZUOqg/OBbiz/ir4Cq2CS9i2
	 yR7CnsqHSVrp3ZGmjBO19j2Jnwo3edbwId7TCk/uTMv/FFjFbnZlNt72Q8VLPhzvvVMnk
	 GMs8JhOOSUF65Dirjfdz+Wr3NUeiZBbZt+QX/TnwysyR3GLuInIX7g7Qi8iJAlJIurA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bsonQVyx8GLVAwxFocG5zSKDseJsEu16d2m3659QhfY=;
	b=r4yxwRyPUfeQFzksylZg81jYffxkJV4hCDVN9MEYoLCl8MFA+yMI8yvKEi2NyQ4x5ZGm
	 5UVxWf+Fy3W2N59pS3fKP7l9p727gcKkdMGi8Ofc2rgfl7RZxPKUfY9U0Du7q3qI+KQim
	 Hc3rHO4ggu3QULKm1zqoktbNgO/1d5/Pa/LMfz1ArB7dA8pjWwTO6anGCaVyTH/FQiio/
	 1QrTcBtab1xdqHaG47OUEO7FqMS6EQnNd0TjDZfNk7mbo/+zoue++rIeGrLIqG4a52h3H
	 qt0IgzvOaNLJGBBhFKuIGInvPvjaVC8j+wcol3v/n4jx1RmjqigAoxdK4U5VcsPrcag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oj6OGKho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4984C606A323;
	Fri, 18 Dec 2026 00:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oj6OGKho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94BB31F000DE;
	Fri, 18 Dec 2026 00:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553452;
	bh=bsonQVyx8GLVAwxFocG5zSKDseJsEu16d2m3659QhfY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oj6OGKhoI9/qbmzzvzBA3kkED+rJcdjqjRcUbi2vnKeUAGmxBcJiMOsVDFB308q6V
	 c6fdwRtFBkAMJqinG3ZfJuFmUgnvemBw2A77eFhcJw1w6rOBY42PtgFT+AQjOyNQhB
	 KIecb3GmrOd1Nkxu5jUD/omxTkfTJfc1tEz7IerAmhVvlh8dD0sLwz+juQgaO4KYSf
	 l0xyrw0qrv5Pd29EdnLxLExAVrOUWsIsR8AhIQ+IbRIL+0WsYuPw10WlaM6KLiW680
	 f9PLVk9axr+11KZ2sno1cElDl1C18RABXZbZ2f3WLmBy34v0IPFGSuCWm4ACmCP4jJ
	 oD2S85pXnSKUA==
Message-ID: <sashiko-outbox-276481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 26/38] tpm2-sessions: Select the bus protection
 hierarchy and hash at boot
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
In-Reply-To: <20261217235106.2732079-27-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-27-jarkko@kernel.org>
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
Date: Fri, 18 Dec 2026 00:24:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] tpm: TPM2_RC_UPGRADE in tpm2_auto_startup() downgrades bus
  protection
- [Medium] tpm: tpm2_load_salt_key() omits tpm2_save_context() after
  primary recovery
- [Medium] tpm: defaulting integrity_hierarchy to off disables HMAC and
  hides null_name
--

commit 4a7aa2cf9e797e3234679e85c191cf5bab7c5fe5
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm2-sessions: Select the bus protection hierarchy and hash at boot

This commit makes TPM 2.0 bus protection opt-in via the
tpm.integrity_hierarchy and tpm.integrity_hash boot parameters, defaulting
to off and SHA-256.  It also exports the salting primary's Name through
integrity_name and retains null_name only for the NULL hierarchy.

> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-ses=
sions.c
> index 39ebdd5f024f8..dd872b548e505 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c

[ ... ]

> @@ -252,6 +237,15 @@ void tpm_buf_append_hmac_session(struct tpm_chip *ch=
ip, u8 attributes,
>  EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
> =20
>  #ifdef CONFIG_TCG_TPM2_HMAC
> +static char *integrity_hierarchy =3D "off";
> +module_param(integrity_hierarchy, charp, 0444);
> +MODULE_PARM_DESC(integrity_hierarchy,
> +		 "TPM2 salting hierarchy: off (default), null, owner, endorsement or p=
latform");

[Severity: Medium]
Does defaulting integrity_hierarchy to "off" regress existing
CONFIG_TCG_TPM2_HMAC=3Dy configurations?

CONFIG_TCG_TPM2_HMAC is already opt-in (default n), so systems that set it
expect active bus protection and the /sys/class/tpm/tpmX/null_name sysfs
attribute.  With this default, upgrading without adding
tpm.integrity_hierarchy=3Dnull to the kernel command line silently disables
HMAC and parameter encryption and hides null_name (returning -ENOENT to
existing certification tools).

[ ... ]

> -static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
> +static int tpm2_load_salt_key(struct tpm_chip *chip, u32 *handle)
>  {
> -	unsigned int offset =3D 0; /* dummy offset for null seed context */
> -	u8 name[SHA256_DIGEST_SIZE + 2];
> -	u32 tmp_null_key;
> +	struct tpm2_salt_key *key =3D chip->salt_key;
> +	unsigned int offset =3D 0;
>  	int rc;
> =20
> -	rc =3D tpm2_load_context(chip, chip->null_key_context, &offset,
> -			       &tmp_null_key);
> -	if (rc !=3D -EINVAL) {
> -		if (!rc)
> -			*null_key =3D tmp_null_key;
> -		goto err;
> -	}
> -
> -	/* Try to re-create null key, given the integrity failure: */
> -	rc =3D tpm2_create_primary(chip, TPM2_RH_NULL, &tmp_null_key, name);
> -	if (rc)
> -		goto err;
> -
> -	/* Return null key if the name has not been changed: */
> -	if (!memcmp(name, chip->null_key_name, sizeof(name))) {
> -		*null_key =3D tmp_null_key;
> +	rc =3D tpm2_load_context(chip, key->context, &offset, handle);
> +	/* Recreate a lost context only if the original Name still matches. */
> +	if (rc =3D=3D -EINVAL)
> +		rc =3D tpm2_create_salt_key(chip, key, handle);
> +	if (!rc)
>  		return 0;
> -	}

[Severity: Medium]
Should tpm2_load_salt_key() refresh key->context via tpm2_save_context()
after recreating the primary?

tpm2_start_auth_session() flushes the transient handle once the session is
created, and userspace TPM traffic drops chip->auth in tpm_dev_transmit().
On a persistent hierarchy (owner, endorsement, or platform), once the saved
context loses integrity (TPM2_RC_INTEGRITY), key->context stays stale for
the rest of uptime, so every subsequent session start pays for a failing
TPM2_ContextLoad followed by a slow ECC P-256 TPM2_CreatePrimary.

[ ... ]

> diff --git a/include/linux/tpm.h b/include/linux/tpm.h
> index a407050f56b78..6d19e7fb212bc 100644
> --- a/include/linux/tpm.h
> +++ b/include/linux/tpm.h

[ ... ]

> @@ -294,6 +285,11 @@ static inline struct tpm_chip *tpm_default_chip(void)
>  }
>  #endif
> =20
> +static inline bool tpm2_integrity_enabled(const struct tpm_chip *chip)
> +{
> +	return IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && chip->salt_key;
> +}
> +

[Severity: High]
Can a TPM2_RC_UPGRADE response during boot silently disable bus protection
even when tpm.integrity_hierarchy is set?

When tpm2_create_salt_key() (or an earlier startup command) returns
TPM2_RC_UPGRADE, tpm2_auto_startup() leaves chip->salt_key NULL and still
returns 0:

drivers/char/tpm/tpm2-cmd.c:tpm2_auto_startup() {
	...
	rc =3D tpm2_sessions_init(chip);

out:
	if (rc =3D=3D TPM2_RC_UPGRADE || rc =3D=3D -ENODATA) {
		dev_info(&chip->dev, "TPM in field upgrade mode, requires firmware upgrad=
e\n");
		chip->flags |=3D TPM_CHIP_FLAG_FIRMWARE_UPGRADE;
		rc =3D 0;
	}
	...
}

The chip still registers as tpm_default_chip().  Because
tpm2_integrity_enabled() now checks chip->salt_key,
tpm2_start_auth_session() becomes a no-op and
tpm_buf_append_hmac_session() falls back to plaintext TPM2_RS_PW
authorization via tpm_buf_append_auth().  A bus interposer returning
TPM2_RC_UPGRADE during boot can therefore force trusted-key sealing and
unsealing to send secrets in plaintext, violating the documented
fail-closed behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217235106.2732=
079-1-jarkko@kernel.org?part=3D26
