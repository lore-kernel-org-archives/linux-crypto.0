Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497467;
	b=kBgTtUyGokuhhN6YMAirsj5pnKwlP+odnSVjRNln9fZmlwpg7YAyAusxBufZQxPfVbbD
	 CzT8xjT6B+tefIhVOq/vtO4iiAaRQzG1aFCeCVzJ3Gmo7SDVXli0N6brWXoPwBymbW/24
	 SX9nJta2TX1CqrVcUAPCHbdcemNwBbkVZChfAXwrDGesJkOWg9JM/xDThUUVoWO6jx/Pk
	 okBoxJ1msBK7kcio42BzpuuliW21gUAO28JScOJ+LZ7TRnYL8ETFu5CTE5RpiBneHKcIu
	 t9vf40jP0mVds5T3RDEgc4m8JiXytrdI2p3NQAJijZjn7pWjJPg0oTZV0jVibYTNIlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hxHqA6m39TZjQvlfElGNW1UHZK4Wdd+ryHrdl45YIC4=;
	b=TYD8HU+9JyOBlKA7ZPZD7P6lwHIUC5I7cdkdUr6znw/WU21QosiLdjV7Mg/aN3fIaRv7
	 iY08NOKSHkpsjSm6EaSNDudYmx6UDsKGuVNqrYkJYzX+1RZak5UkACcXPg8kd6lnB3dC3
	 2fBD93+ud3yZryWeBXcZGbK1KXPmD0o92GZp+ijC5xweoIuAwoiBdkvkduBwT1YnfJgdW
	 EHx9m+DeaJqCG50PxOG4Y2SAnbJiroVr5kPvuyn40qm+jXk+hRI//qWCSGQXL9wZXUmmg
	 yxfkS+Xfvj1G3uYUhpNJA7hGMx410uYa4tXJj2yja2kYuRoAEwle7gA9O2K8RLbjeAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TK6emkxK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98B8606A31F;
	Mon, 28 Dec 2026 22:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TK6emkxK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C2E1F000D9;
	Mon, 28 Dec 2026 22:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497466;
	bh=hxHqA6m39TZjQvlfElGNW1UHZK4Wdd+ryHrdl45YIC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TK6emkxK20Yb5CmDt2q2imbDm82gZYKsTIPCfQ5q8j2HPze9ykRtuOZspPbhzPq6C
	 YnlsQQB+KQpCelgW4DdkWY0ujFHUI43o2+gxLLf7nphTeOQzq0KwnspVjbgw/HNOIx
	 CZ4JRNxRr2E849rGc4O41QI39iI2uUd5zTFPnYjrkxIS6WTb5gaytX4AhuMvHORrxT
	 eR3SDVIpNyq3+sHwPxExDHLMPEwIX+dGT7ypHm0kdD/JjEU5DI7Ca3DLXJ2RUp5p/5
	 byS3TDSvSUzg7pvOPHZ9TBRYs2YFzoe5MK5XBh0wjXE9iETHDm0tgl7593K3haO5YI
	 bm4ETCC2PU/rQ==
Message-ID: <sashiko-outbox-290939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/40] lib/crypto: arm/aes-ctr: Migrate optimized code
 into library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org,
 =?utf-8?b?QnJlbm8gTGVpdMOjbw==?= <leitao@debian.org>, "Nayna Jain" <nayna@linux.ibm.com>, "Paulo
 Flabiano Smorigo" <pfsmorigo@gmail.com>, "Harald Freudenberger" <freude@linux.ibm.com>, "Holger
 Dengler" <dengler@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-24-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-24-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:37:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: unconditional ARM ctr/ccm-aes-lib priority shadows
  hardware offload
--

commit f1f40c253023d99a81a75fa06388dc82c30c244f
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm/aes-ctr: Migrate optimized code into library

This commit migrates the ARM AES-CE and bit-sliced NEON AES-CTR
implementations into the AES library, removes the old skcipher glue
algorithms, and re-enables ccm-aes-lib on ARM.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 7c918447df015..deb97d4c166e4 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -699,7 +699,8 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  	{
>  		.base.cra_name =3D "ctr(aes)",
>  		.base.cra_driver_name =3D "ctr-aes-lib",
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
> +				      IS_ENABLED(CONFIG_ARM64) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
> @@ -1264,8 +1265,7 @@ static struct aead_alg aead_algs[] =3D {
>  	 * the arch-optimized AES code is migrated into the library.
>  	 */
>  #if IS_ENABLED(CONFIG_CRYPTO_CCM) && \
> -	!(IS_ENABLED(CONFIG_ARM) || \
> -	  IS_ENABLED(CONFIG_PPC) || \
> +	!(IS_ENABLED(CONFIG_PPC) || \
>  	  IS_ENABLED(CONFIG_S390))
>  	{
>  		.base.cra_name =3D "ccm(aes)",
> @@ -1274,7 +1274,8 @@ static struct aead_alg aead_algs[] =3D {
>  		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
>  		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
>  		 */
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
> +				      IS_ENABLED(CONFIG_ARM64) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,

[Severity: Medium]
Should ctr-aes-lib and ccm-aes-lib unconditionally use priorities 500 and
410 on CONFIG_ARM?

When CONFIG_KERNEL_MODE_NEON is disabled or the CPU lacks HWCAP_NEON,
aes_ctr_arch() is absent or returns false, falling back to scalar AES.
Previously, ctr-aes-ce (300) and ctr-aes-neonbs (250) were only registered
when those CPU features were present, and ccm-aes-lib was disabled on ARM.

On 32-bit ARM SoCs with DMA crypto engines (such as stm32-cryp at priority
300 or ccree at 400), this shadows the hardware drivers and diverts
ctr(aes) and ccm(aes) onto scalar AES, or onto bit-sliced NEON CTR and
scalar CBC-MAC on NEON-only CPUs without AES-CE.

Choosing the priority at runtime based on detected CPU features (or
keeping it lower when AES-CE is unavailable) would avoid overriding
hardware accelerators.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D23
