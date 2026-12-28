Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497788;
	b=hoJUVYpYLkA84nxGS/0zO79Yy9k25hF/86+0IGr6kZ5i+HYRkfxwBEf36J7T0tVfl82k
	 r3MJFgewhMya79m1bgLejPeo9HzS5FMirS/PSAAEh8PIluGQz4YU7cxZJ9J3outlpZtOs
	 Uj2F1uEyiPCy0fqrshhsWrUY2fMkk0AdeN/aPSwAFBV09Yj6iqHBbfjHhqKr8dXEw4U3U
	 jc9hXv5MVnVAa/tUnHx4acsj+0pUbQbTXySxKogtTUyP+W74q0rn+udbFRXLZaNx95E0y
	 L+urqaHYoJkzQxsrSbXGRKS4cf5qjHQsMfCv8CKVmikbREN2R9zTGOdIUuRwmN9FzcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BAda1oImM5sXM3LSTFBdXEucPu7/9Iau+M3Thnpfsaw=;
	b=V+82wmyW48SSfu6YEuPuRYCItryRkfzG8udILprQYRLpvq2FSlk9dWWfwzj7sn6Gp5Yz
	 gNq12rWLpqVJ2pu5JhAQP5RN1l+3B4ttF93ReChqjlfpnvb8V5UUZTDkZSWlMY/Ma3d2l
	 JU++pLVjmOEAIcu/RgMWwOxI231HcT4F9CQCo9QYZ16QoBvGD1dzUuaMSiWoMwRApD4Ml
	 Urt5ZPm6/90Yw+ayCjHaocohH2sZs7nDmaoMgi4l1St7I7nzx4KdOgtq/32BZNQF/8jnm
	 SK/FEslHZYR/OAbNq/+2O8tl5LbXNkHEQhaH3U14eYvB7KAGipRREvcko7GoNnGSPHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHQxXITz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B64606A31F;
	Mon, 28 Dec 2026 22:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHQxXITz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0A41F000DC;
	Mon, 28 Dec 2026 22:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497788;
	bh=BAda1oImM5sXM3LSTFBdXEucPu7/9Iau+M3Thnpfsaw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BHQxXITzDsBV3YvRo1nCnFxkm5abori9ltrd2Jw1/iFjm0xJTxCr8cFaomEm24J6A
	 ah1hCJy7mhZ/prT5byLgCvPxzM1oVku0jZmX9I27ovG7ly9cNcmHL9GvpMj4j2hzth
	 zUY8onSY2PA66qPm065rZkw0ks/qXjZe7GPhKQpQgoVB3thbL0HqRIRMVwLHATGYOw
	 ljUo8aPXfsofoTQyTum8dEAzOEAIlvuW7EpEp4SIlGURV8puZAJsfiO6cEL3C7NJ4h
	 hbELe4QN0ZBLYKC0I4UNmvIlf4D8A5faBA/yZTRf6hjIAK6q1qtOZb54yoL0pTipi7
	 7X1nZ3YoZt7Kg==
Message-ID: <sashiko-outbox-290952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 35/40] lib/crypto: powerpc/aes-ctr: Migrate optimized
 code into library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org,
 =?utf-8?b?QnJlbm8gTGVpdMOjbw==?= <leitao@debian.org>, "Nayna Jain" <nayna@linux.ibm.com>, "Paulo
 Flabiano Smorigo" <pfsmorigo@gmail.com>, "Harald Freudenberger" <freude@linux.ibm.com>, "Holger
 Dengler" <dengler@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-36-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-36-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:43:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: aes: unconditional CONFIG_PPC priority shadows PPC4xx
  and NX offloads
--

commit d103db0f0b325d2784b119d2bd09031f350e9c4a
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: powerpc/aes-ctr: Migrate optimized code into library

This commit replaces the PowerPC SPE and POWER8 VMX AES-CTR skcipher
drivers with implementations of the AES-CTR library hooks and raises the
priority of ctr-aes-lib and ccm-aes-lib on PowerPC.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index a26deaf15a661..e7f84c0fe2f8f 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -699,6 +699,7 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  		.base.cra_driver_name =3D "ctr-aes-lib",
>  		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
>  				      IS_ENABLED(CONFIG_ARM64) ||
> +				      IS_ENABLED(CONFIG_PPC) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_S390) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
> @@ -1261,14 +1262,7 @@ static struct aead_alg aead_algs[] =3D {
>  		.chunksize =3D AES_BLOCK_SIZE,
>  	},
>  #endif /* CONFIG_CRYPTO_GCM */
> -	/*
> -	 * Don't register library-based "ccm(aes)" on architectures where it
> -	 * might block a "better" implementation from being instantiated via the
> -	 * "ccm" template.  These exclusions are temporary and will go away as
> -	 * the arch-optimized AES code is migrated into the library.
> -	 */
> -#if IS_ENABLED(CONFIG_CRYPTO_CCM) && \
> -	!IS_ENABLED(CONFIG_PPC)
> +#if IS_ENABLED(CONFIG_CRYPTO_CCM)
>  	{
>  		.base.cra_name =3D "ccm(aes)",
>  		.base.cra_driver_name =3D "ccm-aes-lib",
> @@ -1278,6 +1272,7 @@ static struct aead_alg aead_algs[] =3D {
>  		 */
>  		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
>  				      IS_ENABLED(CONFIG_ARM64) ||
> +				      IS_ENABLED(CONFIG_PPC) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_S390) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||

[Severity: Medium]
Can setting cra_priority to 500 for ctr-aes-lib and 410 for ccm-aes-lib
on all CONFIG_PPC builds shadow hardware crypto offload drivers with
generic software AES?

CONFIG_CRYPTO_LIB_AES_ARCH is only enabled for PPC && (SPE || (PPC64 &&
VSX)), so platforms like AMCC PPC4xx use generic C AES.  On POWER7 and
POWER7+ systems lacking PPC_FEATURE2_VEC_CRYPTO, have_vec_crypto stays
false and aes_ctr_arch() likewise falls back to generic C AES.

Because ctr-aes-lib (500) and ccm-aes-lib (410) register above priority
300, Crypto API lookups for ctr(aes), ccm(aes), and templates such as
rfc3686(ctr(aes)) will silently select generic software AES over
priority-300 hardware drivers like crypto4xx and NX.

Setting the higher priority only when arch-accelerated AES is available
at runtime would avoid demoting those hardware offloads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D35
