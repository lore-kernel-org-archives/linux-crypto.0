Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497545;
	b=n9r3TNXjPmMUjkYaYEMwMD1wxR/KdtFY8DQVV+J9qdKGqqrGP34eQzbrTVu+91P+lD2q
	 NuPXL2llE4npT8mpUqGIl/uZnOP/sGTnN5/UFy0qd8t0fZFrjS0JYemSg/bgVzBatMslt
	 0oAz/gAnyniUbvE/Rh3+RW9Z3oxHJjytStpvkF9jYGQaCYzPEK6X8r4Z41M/n2gp9Payj
	 NgaGq9g5al5Z86HDosYjKGvvjJ9Z0J6NQ7UVXFG3TepHeu23kSjdmbCFdbgbVcGCGzLRb
	 hgupCacw5ULaMJ0PJT0prlc6SCM4/KXkPLNb3oQoCRtMc8t4/N4mFXb481VMRr6ZHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V46pAII2ERksncV9F9M1tmYJMXzkGkoq90xmN4lsU34=;
	b=xz7tLCGopTJr6uBR6CvepIxDY06aEiBhtiBQdyl9gl/4cbBoM9KxkfEr3Ae+4KT2/gEe
	 s/JnVwRZQ2+PyMus8y0Tv6WcdAhZtGYtbi517FLIuCFDew41f7ztq7mLo2AX9NBVQJLqC
	 0kLMIDfki37HAqeGSg7lmALa8KqvwlUS5X5MtoI01GMccf8RkrwyJhNo/vee5nblPCaFk
	 EA7XF7A7AtGYTVpUDzfpQwo9GZgWC6dIvrw/Ekci0kZ+l9L86wyzZD+Kzw36iL+prL9jP
	 udeeqLb5SwXaTYOumcXWuAi4bxNnIk8HJA8G8eiytVkLhpV6a0p2aHysMGVwY5QJnTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n4Cqdq4/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8839B606A31F;
	Mon, 28 Dec 2026 22:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4Cqdq4/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C70AE1F000D9;
	Mon, 28 Dec 2026 22:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497545;
	bh=V46pAII2ERksncV9F9M1tmYJMXzkGkoq90xmN4lsU34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4Cqdq4/0iWgiti0NaBaYuROhufmnJNSjE5rnED4USE6anxZ7pQw0xDWCGIsZLgvR
	 A8pzPXKc+aAXG2zze+yUOpf2Pwb9FC8vvKVKgqHMuPkM3rUOtU6lO3ph4ayeQCXppi
	 +9l0wNkmkEJUFDf29ko0SqIG/DRDQYgJVIFeiSTUMN8CvIdRKNnBpVHob+b7Gj7c5z
	 fARYl8rFXCUiKoHURk8J6Q+4Kj6OFkRoZpQVnne0TTV6rYsfRqp4bwL6nBBJ1VVKLS
	 jvCqqiIai+9GGxSGqzfYSAKt4BG5bXVk5QQqcJBewTMz2dDAJPWogv7Loh1k61+szN
	 qput01HgSL4AQ==
Message-ID: <sashiko-outbox-290944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 26/40] lib/crypto: arm/aes-gcm: Migrate optimized code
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
In-Reply-To: <20261228222145.1157409-27-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-27-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:39:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: aes - aead_sg_get_linear() disables fast path on ARM
  HIGHMEM
- [Low] ARM: configs: milbeaut_m10v_defconfig drops AES-GCM support
--

commit 65d731fc3f190a482383b0037b1a8fbce5973000
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm/aes-gcm: Migrate optimized code into library

This commit migrates the 32-bit ARM AES-GCM Crypto Extensions implementation
from arch/arm/crypto/ into lib/crypto/arm/, re-enables gcm-aes-lib and
rfc4106-gcm-aes-lib on ARM, and removes CRYPTO_GHASH_ARM_CE and its
defconfig entries.

[ ... ]

> diff --git a/arch/arm/configs/milbeaut_m10v_defconfig b/arch/arm/configs/=
milbeaut_m10v_defconfig
> index 11866650713f2..c5759d9e187c9 100644
> --- a/arch/arm/configs/milbeaut_m10v_defconfig
> +++ b/arch/arm/configs/milbeaut_m10v_defconfig
> @@ -97,7 +97,6 @@ CONFIG_CRYPTO_SELFTESTS=3Dy
>  # CONFIG_CRYPTO_ECHAINIV is not set
>  CONFIG_CRYPTO_AES=3Dy
>  CONFIG_CRYPTO_SEQIV=3Dm
> -CONFIG_CRYPTO_GHASH_ARM_CE=3Dm
>  # CONFIG_CRYPTO_HW is not set
>  CONFIG_DMA_CMA=3Dy
>  CONFIG_CMA_SIZE_MBYTES=3D64

[Severity: Low]
Does removing CONFIG_CRYPTO_GHASH_ARM_CE=3Dm without adding
CONFIG_CRYPTO_GCM=3Dm drop AES-GCM support from milbeaut_m10v_defconfig?

Unlike multi_v7_defconfig and omap2plus_defconfig, nothing else in this
defconfig selects CRYPTO_GCM.  Since crypto/aes.c gates gcm-aes-lib and
rfc4106-gcm-aes-lib on IS_ENABLED(CONFIG_CRYPTO_GCM), this build silently
loses gcm(aes) and rfc4106(gcm(aes)) unless CONFIG_CRYPTO_GCM=3Dm is added.

[ ... ]

> diff --git a/crypto/aes.c b/crypto/aes.c
> index f122d2b3a9f94..0cd84b96896a9 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -1217,14 +1217,14 @@ static struct aead_alg aead_algs[] =3D {
>  	 * code is migrated into the library.
>  	 */
>  #if IS_ENABLED(CONFIG_CRYPTO_GCM) && \
> -	!(IS_ENABLED(CONFIG_ARM) || \
> -	  IS_ENABLED(CONFIG_PPC) || \
> +	!(IS_ENABLED(CONFIG_PPC) || \
>  	  IS_ENABLED(CONFIG_S390))
>  	{
>  		.base.cra_name =3D "gcm(aes)",
>  		.base.cra_driver_name =3D "gcm-aes-lib",
>  		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
> +				      IS_ENABLED(CONFIG_ARM64) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,

[Severity: Medium]
Does enabling gcm-aes-lib and rfc4106-gcm-aes-lib on 32-bit ARM regress
per-packet latency on CONFIG_HIGHMEM=3Dy kernels?

aead_sg_get_linear() in crypto/aes.c unconditionally returns false when
IS_ENABLED(CONFIG_HIGHMEM) is true, even when all scatterlist pages are in
low memory.  This forces every crypto_aead AES-GCM request on 32-bit ARM
HIGHMEM kernels onto crypto_aes_gcm_{en,de}crypt_nonlinear().

Whereas the deleted ghash-ce-glue.c processed single-page packets in one
kernel_neon_begin()/kernel_neon_end() section, the nonlinear path incurs 4
to 7 separate NEON enable/disable cycles per packet (for J0, AAD, payload,
tail, and length block) and loses pipelined J0/tail encryption.

Checking !PageHighMem(sg_page(sg)) per scatterlist entry in
aead_sg_get_linear() would keep linear low-memory buffers on the one-shot
fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D26
