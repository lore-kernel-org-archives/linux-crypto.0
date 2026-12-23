Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005574;
	b=yeuWWr5nC47oayHsDVnSp7+/3a9lyCyqiFUjB2xqmkuUg2lWSUpc9SauDAXgFcHwk39b
	 Upppvevf5OqGwNB2nJiNtAlUY7hI+8WhE7zUAi+NRA0O8qoJP6KKp6RhXBhGfXOg+oBjv
	 dVKkcw2cyO5CNxbJ13t7wTxugMKFL3xU5aGK9zZuJ/Z6+/mGj96GIZq3r6EQ4Lc+/+f4U
	 xUgsAjTS5jV41hkD5O0XOTS5Cqjlb1R/O8houldGg9qsE56+5Q3mN9yukyBMUo8+qWs0p
	 SVKHEIv85GRLof0JLfM7nEtF/qqwu9uef0CsCje5fLeCYPaoNQ1LkV3U3ixGPtrYbxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tMrgVnTgFZtd2BzkHRFd5R/Ke6nIED+Jr5Ibos4c6GY=;
	b=jegR3haxmPVQ1iOiEq/eseokh5QT97ImcLCviGwxWqxgZ5SY9oFg8CFNNNgeuPJq4V+g
	 +yeDjh9K6aC8eIzcBEJyZhvYF89yuoMuE4Lt5qZjl4CJmiXrJ/Haq6GLL8JCBRq3aJOs4
	 iw59ZLRHzPIDn7cjIqhuBiHmc3YYWSS+j6KcU/W8EOHUgXYJlUYFEszcpRCgf6TIqVePX
	 L31ZR/Jdwr1VwOolSYibTdFzCKNJQtiaTo2BGXZQ3JP4V37QRdeWKwxnLJbfvj1c9oGVa
	 WMQpkUaIKWR3ltxDaQEQ40oTmkz/hiq6q/jlqEHyN0TKTLG5kgZenXA8/ITKCpg9vaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvAF8H43;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7290606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 05:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvAF8H43
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF2A1F000D9;
	Wed, 23 Dec 2026 05:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005574;
	bh=tMrgVnTgFZtd2BzkHRFd5R/Ke6nIED+Jr5Ibos4c6GY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UvAF8H43ZyLmuf0qYEMRAqi9ZCxEyGVmU0RHy8O0PN2bPFny6d/rxLK3eUbrbfXsB
	 Z1qxa6rYBOIw5LhfIy7GIY7SYDLz9ngIxXQnMrEOZ7rgmH/UNu71fPvgcAbxsZYAfE
	 0pNaL5EZpmaxFfzQ39mpvgcnwA+QmwGy5wIrcq87tmlmvLu2rso1yRJnueezDoCvud
	 6EUSRUqUwZSEQfMB8+5qEn0w5yUqPd9d/0TUse6aGLn46aeT93vBR+IhtYoiyWsNJF
	 svRz3EzMBVgdC1Ad69KDHkRUxak0+MX1OZiuxdvqSD9q0QzswSJeZqUfI086xFK4wa
	 r5ug75I5kiNjw==
Message-ID: <sashiko-outbox-285615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] crypto: aes - Prioritize library modes over
 template instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
In-Reply-To: <20261223054711.170101-4-ebiggers@kernel.org>
References: <20261223054711.170101-1-ebiggers@kernel.org>
 <20261223054711.170101-4-ebiggers@kernel.org>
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
Date: Wed, 23 Dec 2026 05:59:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: aes: unconditional AEAD priority boost shadows HW
  offload drivers
- [Low] crypto: aes: xts-aes-lib priority 510 overrides Chelsio chcr HW
  offload
--

commit e3b24cc6ea1e744c279f9f716fbb1014657c6a9a
Author: Eric Biggers <ebiggers@kernel.org>

crypto: aes - Prioritize library modes over template instances

This commit raises the cra_priority of the direct library-based cts, xts,
gcm, rfc4106, and ccm AES algorithms in crypto/aes.c so they rank above
the corresponding template instances.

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
Does raising xts-aes-lib from 500 to 510 unconditionally override the
Chelsio T6 hardware offload driver (xts-aes-chcr, priority 500) on x86,
RISC-V, and SPARC?

Previously, xts-aes-chcr won the priority 500 tie when loaded after
crypto/aes.c due to head insertion in crypto_alg_list and strict priority
comparison in __crypto_alg_lookup().

At 510, xts-aes-lib wins regardless of load order, silently demoting
xts(aes) workloads such as dm-crypt from ASIC offload to CPU execution, or
to block-by-block generic C AES on CPUs without AES-XTS instructions.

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
Can boosting these AEAD priorities unconditionally at compile time shadow
hardware offload drivers on systems without matching CPU acceleration?

Because crypto_aes_mod_init() registers aead_algs without checking runtime
CPU crypto extensions, gcm-aes-lib (510), rfc4106-gcm-aes-lib (520), and
ccm-aes-lib (410) now override lower-priority hardware engines such as
StarFive JH7110 (priority 200) on RISC-V and SafeXcel (priority 300).

On platforms like JH7110 without Zvkned/Zvkg, this silently demotes AEAD
traffic to pure software C.  In addition, none of x86, RISC-V, or SPARC
implements aes_cbcmac_blocks_arch() (so ccm-aes-lib runs single-block
aes_encrypt() per block), and SPARC has no arch-accelerated GHASH.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223054711.1701=
01-1-ebiggers@kernel.org?part=3D3
