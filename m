Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553707;
	b=tYpiRFZRy5wKWS4rkvlOlpGh3muBwzl6hVGT2ipjQpr+fCF92poPDrWjtOaOEMAjSFk0
	 vXXCX/otsQL/8YxJBI0efwisHHzPQTFwYVCIFwFtqh/dHel16puVrK2jnxvuToB8g9Wpe
	 amMSEYC7FftP4hGfb9ara06DQVJnlufJY1Xw9blJ5nVM3ryt9Klo8LECjQg41fZrWj6hU
	 EZXJjs9IHuKY4AYBlIcsB3lrSsMFBGhG0FcYwCSex9n54vziilD7hoUGYOyagkyOxm0ie
	 4r4zauMbsF3OgGswVz3axCHpnaJFj4XwC8++lg3oO3zrXgFKNR7l7G2mdniwI1xDFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0/CaYctqk5ov/626vy8GrY/GZuYshHIrv2EmNY4H92I=;
	b=VifZzvIpsPV5k0obikS3m+iu1VfR+nYjLtu8yqKRhzcIa/2slQsv2xoIoM3svL0B1L3r
	 O1n5oAZCRgoigOxTQ0jpg2DQxKfbmaAjHofH0bYlQtjDvoJquycg0vXZiO0boRNbUGxen
	 ZEQq68M5nZ/6lszDtv2uQPHTQz8ysu44CASk6oCumeQae4P6uBWVWeDSL7N7fgXrxYWVs
	 P4w9wvduXNQ4kqoxZ854VCczsnDo/8FwzueToRnS3LY1Q3IiN7b7xewGiloEUtIs6VEhk
	 /GhN+hg4amxV0aIMIguexWeTdZHP80jhS9S4CIn6SEXAAWoelxN5Ia8b17pR9mTCyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxCkcQj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C850606A329;
	Fri, 18 Dec 2026 00:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxCkcQj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23BCA1F000D9;
	Fri, 18 Dec 2026 00:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553707;
	bh=0/CaYctqk5ov/626vy8GrY/GZuYshHIrv2EmNY4H92I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HxCkcQj1MJVvKTuFyhMZI0G4EFpNsluC45dOczPR4+zKEjt4OIPBgMQYO6d3NJJFu
	 IfNpR3rAtaWwW14KjM3jU/W9l73kxgMRs+PDCZkvQ5bbu9wDmoNxJC8GbD69jpj0nC
	 iIFjW5M+WaULfnyzuYL4aw7RId8lOpDIsyVGP/I1TIXWxFOaxSzfRYuVkzx/hS0CIE
	 Oa/GESBYGER/iteTFvB1wM9dL3fZhK6cse/3VyBC/pN1v+AXwhUpnYGYbFcyPO4UKw
	 tpHIhzMCd11Y8RN8pvForif/Tu4XWeIoGQWQEqfJK5W0ogt1cI+JvosHEGeR3It3CZ
	 P8owoja9QUUng==
Message-ID: <sashiko-outbox-276488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 32/38] KEYS: trusted: Size payloads for larger TPMKey
 policies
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
In-Reply-To: <20261217235106.2732079-33-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-33-jarkko@kernel.org>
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
Date: Fri, 18 Dec 2026 00:28:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] keys: declare and initialize __free() options in one statement
  in trusted_tpm_crypt()
--

commit d6f23dabfb09ec39342f04c65df248ed2fb4d56c
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

KEYS: trusted: Size payloads for larger TPMKey policies

This commit increases the maximum TPM trusted key blob size to 2048 bytes
and the policy command limit to 24, allocating policy state on demand and
sizing key payloads dynamically.  It also encodes TPM2 keys in the unused
tail of the create reply and consolidates TPM seal/unseal option handling.

> diff --git a/security/keys/trusted-keys/trusted_tpm1.c b/security/keys/tr=
usted-keys/trusted_tpm1.c
> index 0e1b568fdeef2..7122fef1a29b4 100644
> --- a/security/keys/trusted-keys/trusted_tpm1.c
> +++ b/security/keys/trusted-keys/trusted_tpm1.c

[ ... ]

> +static int trusted_tpm_crypt(struct trusted_key_payload *p, char *databl=
ob, bool seal)
>  {

[ ... ]

> +	struct trusted_key_tpm *options __free(kfree_sensitive) =3D NULL;
> +	int tpm2 =3D tpm_is_tpm2(chip);
> +	int ret;
> =20
> -	tpm2 =3D tpm_is_tpm2(chip);
>  	if (tpm2 < 0)
>  		return tpm2;
> =20
> -	options =3D trusted_options_alloc(tpm2);
> +	options =3D kzalloc_obj(*options);
>  	if (!options)
>  		return -ENOMEM;

[Severity: Low]
Can options be declared and initialized in one statement right after the
tpm2 < 0 check instead of initializing it to NULL at the top of
trusted_tpm_crypt()?  The cleanup.h convention prefers single-statement
definition and initialization when the scope matches, as done in
trusted_set_payload().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217235106.2732=
079-1-jarkko@kernel.org?part=3D32
