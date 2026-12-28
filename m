Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497294;
	b=JkBcIIimVhPJQaX4pKej+5AWOgRVeiRDupNCXhjBZOUtjbI7I6iojkzg7rGGjpJCU4H0
	 NT3xE4ngeh01Y2B+BfISxqNIpEYmVX/qa7IQE0ieEXJVHaNGiBtRuwh11szXHzcjiR3hR
	 H2ZQ5xjq77+YWMXnw0Nxo8EzGxMAl4hRCuP5N5sozlOfvxFuGsHUfSrfVGjPVTp2nb3Jn
	 NsTBRWbrMojaF5CKe57jwgUxi1CGbIkhIVHOHT0nNtj0Wq7K85D7jjqPvCrp2Hg21+O/C
	 K8sjCarIVHlHRpkh117sVOF2yfW2HBb+pZdN5YR9P2/u4BO6L05RgePoTVHSKyia8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F6fruIxTZmdjpi30qJ05XvCQIM/mxhpk4KzhupAqJwc=;
	b=5ddp4sT8gHcgzEAhtmlcseAEILvUmuCZ9fAK+xSM9OgZOlUAQhqLHrcnecOvbLnPuGuv
	 dIxNfzre32Gvvk8Lwe9CsS+UH5ti2+2jqZDZUeZrVZupg6JvdQfJcvI+vYGVCbncwb9PN
	 iPx8PYp1c2lX0ZgJ99IpYWPDBVEpCZWz165w23mFwCgzxdpxatgXy7FhAMF78ycbsEqxb
	 HTgffKpBX/v3lskXnKo9KI5LOb3tf6vNBeJZ02VH1UwAhhC4hYwDep0bMACdflbbG2jsU
	 WH6Kys216eHcx8HzSOSoqWz1sMxILmjXo1LghKcbNCMtFAG3qdpCcPQlIu7Gjt8dJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlXvziUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4DD606A31F;
	Mon, 28 Dec 2026 22:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlXvziUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF421F000DA;
	Mon, 28 Dec 2026 22:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497294;
	bh=F6fruIxTZmdjpi30qJ05XvCQIM/mxhpk4KzhupAqJwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UlXvziUHAmh6aRFIKmb75UyimQJx1q49EZ25SAtV1UVfsb3sG3PQsL1XQQM6/aOQV
	 szKZAusWedyemSc5rnBihukZp/fedfzhC9lT4Sd3sXOECQSVVzm5f2yt7BmcLVRNZi
	 v8xE64X595naW45gdmiyV21aTMo7jDgW0BIMyWmji4HmSA6+BmW921HRTajwgfH7ZC
	 klQSqKVHYVZK05EC1jQDMjyvJrxL+lniMOIBKu2bTOm/kfv4DtdtYw+MVzj69f/14X
	 EGJMpAmIxs+udql6/oQpZeAie3BRtSIogwtyzWNiK5n3JGzBbWd4jXttCaKyEHfseD
	 6FYyWGiza4loA==
Message-ID: <sashiko-outbox-290930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/40] crypto: aes - Prioritize library modes over
 template instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org,
 =?utf-8?b?QnJlbm8gTGVpdMOjbw==?= <leitao@debian.org>, "Nayna Jain" <nayna@linux.ibm.com>, "Paulo
 Flabiano Smorigo" <pfsmorigo@gmail.com>, "Harald Freudenberger" <freude@linux.ibm.com>, "Holger
 Dengler" <dengler@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-2-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-2-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:34:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: compile-time AEAD priority boosts shadow HW offload
  on RISC-V/SPARC/x86
- [Low] crypto: bumping xts-aes-lib to 510 overrides Chelsio T6
  xts-aes-chcr
--

commit 7a2bcc5d63d142d2bdfb8b8f89026878b9d4c7dc
Author: Eric Biggers <ebiggers@kernel.org>

crypto: aes - Prioritize library modes over template instances

This commit raises the cra_priority of the library-based AES mode
implementations (cts, xts, gcm, rfc4106, and ccm) in crypto/aes.c so
they outrank the corresponding template instances.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 2d884ff8c6945..71f4bf9f31c79 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c

[ ... ]

> @@ -726,9 +727,10 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  	{
>  		.base.cra_name =3D "xts(aes)",
>  		.base.cra_driver_name =3D "xts-aes-lib",
> +		/* 10 above xts(ecb-aes-lib) */
>  		.base.cra_priority =3D (IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
> -				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
> +				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
>  		.base.cra_blocksize =3D AES_BLOCK_SIZE,
>  		.base.cra_ctxsize =3D sizeof(struct aes_xts_key),
>  		.base.cra_module =3D THIS_MODULE,

[Severity: Low]
Does bumping xts-aes-lib from 500 to 510 unconditionally override the
Chelsio T6 hardware offload (xts-aes-chcr, priority 500) on x86, RISC-V,
and SPARC?

Previously, on a 500-vs-500 tie, __crypto_register_alg() prepended the
later-loaded PCIe driver and __crypto_alg_lookup() kept the first match
on equal priority, so AF_ALG and other mask=3D0 callers used xts-aes-chcr.

With priority 510, xts-aes-lib always wins regardless of load order, even
on CPUs without AES ISA extensions where it falls back to generic C,
while cbc-aes-lib and ctr-aes-lib remain at 500.

[ ... ]

> @@ -1209,7 +1211,10 @@ static struct aead_alg aead_algs[] =3D {
>  	{
>  		.base.cra_name =3D "gcm(aes)",
>  		.base.cra_driver_name =3D "gcm-aes-lib",
> -		.base.cra_priority =3D IS_ENABLED(CONFIG_X86) ? 500 : 110,
> +		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_RISCV) ||
> +				      IS_ENABLED(CONFIG_SPARC) ||
> +				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
>  		.base.cra_blocksize =3D 1,
>  		.base.cra_ctxsize =3D sizeof(struct aes_gcm_key),
>  		.base.cra_module =3D THIS_MODULE,
> @@ -1224,7 +1229,10 @@ static struct aead_alg aead_algs[] =3D {
>  	{
>  		.base.cra_name =3D "rfc4106(gcm(aes))",
>  		.base.cra_driver_name =3D "rfc4106-gcm-aes-lib",
> -		.base.cra_priority =3D IS_ENABLED(CONFIG_X86) ? 500 : 110,
> +		/* 10 above rfc4106(gcm-aes-lib) */
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_RISCV) ||
> +				      IS_ENABLED(CONFIG_SPARC) ||
> +				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
>  		.base.cra_blocksize =3D 1,
>  		.base.cra_ctxsize =3D sizeof(struct aes_rfc4106_key),
>  		.base.cra_module =3D THIS_MODULE,
> @@ -1251,7 +1259,13 @@ static struct aead_alg aead_algs[] =3D {
>  	{
>  		.base.cra_name =3D "ccm(aes)",
>  		.base.cra_driver_name =3D "ccm-aes-lib",
> -		.base.cra_priority =3D 110,
> +		/*
> +		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
> +		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
> +		 */
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_RISCV) ||
> +				      IS_ENABLED(CONFIG_SPARC) ||
> +				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
>  		.base.cra_blocksize =3D 1,
>  		.base.cra_ctxsize =3D sizeof(struct aes_ccm_key),
>  		.base.cra_module =3D THIS_MODULE,

[Severity: Medium]
Can these compile-time IS_ENABLED() priority boosts silently shadow
dedicated hardware AEAD accelerators when the CPU lacks crypto ISA
extensions?

On StarFive JH7110 RISC-V SoCs, starfive-gcm-aes and starfive-ccm-aes
register at priority 200, which previously beat gcm-aes-lib and
ccm-aes-lib (110).  With priorities raised to 510 and 410, IPsec and kTLS
silently fall back to generic scalar C on U74 cores without Zvkned/Zvkg.

Inside Secure SafeXcel (priority 300) is similarly shadowed for CCM on
x86, RISC-V, and SPARC, and for GCM and RFC4106 on RISC-V and SPARC.

None of those architectures implements aes_cbcmac_blocks_arch(), so
ccm-aes-lib calls aes_encrypt() per 16-byte block in aes_cbcmac_blocks()
(with per-block FPU/vector context switches even with CPU AES support),
and SPARC has no arch-accelerated GHASH.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D1
