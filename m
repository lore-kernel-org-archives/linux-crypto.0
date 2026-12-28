Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497611;
	b=IQ5v8iiwSdlUc0bLSn9jDJp3M+onhDDMtRCeB7vT2dhAelSDkVCrH6mf/eOCDnEYSVLy
	 Y/qxsvfAbfsVIeiDEpOg+5tifeYHtNxB8m9tWR1XkYxLTZSXHoww4DuUHk/sZHi6wwr1o
	 faTWEpPVYcayCwk5SanEMvkpoaaxLw8Yyms7aQsp+wcdDTV8h+WVZAnCr4hj9P8WUg7j6
	 /72UuMzhFBL35oBbbnsNLL6wH/nYbcvs5dlOO5YiQhFWlMBKwJqcLl+5kIIQv2qOl33qt
	 cbnoRID18poykRCJOdGv0FfSHVa1RwhFpxM124KLMstJnDXL90uzdHcvctNZ9mZXJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TDdBMkEaQLGBnwV4lJNSeRCeYV2FedtCUN4YHgJRvEY=;
	b=SAYWLvZkzhRQ6RCO0Fk0GLpU8EZ1YJQvAL9tmXO4y9AR0yWVHoav3rEIW3eH0eKxOePX
	 vLe9W+ruuVTmKoZBinWZKv6nkKlKlb8F6zsvE9gbvi8kPI1hyoiJSXErt9F+nihGrfVE5
	 Gg8rRjFhAHctaU4XC+ow9OVEobkw7N5W+INlwE8U7phhpcdKNNCvj1PF0/SYmAnax0Q6r
	 tAavk6KFUAEHN7iZpYJODAP0DPFVljXIEXGD+wd/JCm6ghxSIFc8yA6MWnNLVFVj9ZcYt
	 HV8pW8YBOYVTwyYgUaM/YBUCE0NU7f9n/pbWuAizme3zp/FWDyGSjpGr+2vHE7Q9FWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/BUrVQ0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31392606A31F;
	Mon, 28 Dec 2026 22:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/BUrVQ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173161F000D9;
	Mon, 28 Dec 2026 22:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497610;
	bh=TDdBMkEaQLGBnwV4lJNSeRCeYV2FedtCUN4YHgJRvEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G/BUrVQ0CycYvt/XHnoV6AaHB1cf7vJrCzAaMhFqQyiyk6eO9FTWfcrUaWh7YxdIC
	 3AbnENgvfu2WZUGXJvXVE3D4Ur/glzchnz8/Z4ZZHDpFByOROYz6ZTg++uQ3h53/Xv
	 BXDKR0tB5hWQ+coD4uYBMsCa/oV9GHQO+psEJbM5+kKv3v3wpMaEsvuKvtERExF3Sv
	 R5147OBlhzfOuGeWm/TK3DFwy+bsPDiLL4ti3+wgel/r3F66coJI/1/xFR+fpBaChj
	 wvrGelLxMa4ZZLkAkMlRnv2gvqLejSWb2jv5IsxJBRj+m/RJzE/fngyz5RuV6lJg0t
	 xUfWPBSRDPCaQ==
Message-ID: <sashiko-outbox-290946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 24/40] lib/crypto: arm/aes-xts: Migrate optimized code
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
In-Reply-To: <20261228222145.1157409-25-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-25-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:40:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: aes: ARM xts-aes-lib priority 510 shadows hardware
  XTS offloads
- [Low] arm: milbeaut_m10v_defconfig: removing ARM AES options drops
  xts(aes)
--

commit ac1e44f35e417ea65ae1ddcd6b9eb520f73e4479
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm/aes-xts: Migrate optimized code into library

This commit migrates the ARM NEON bit-sliced and ARMv8 Crypto Extensions
AES-XTS implementations into lib/crypto/ and removes the standalone
aes-arm-bs and aes-arm-ce crypto_skcipher modules.

> diff --git a/arch/arm/configs/milbeaut_m10v_defconfig b/arch/arm/configs/=
milbeaut_m10v_defconfig
> index 77b69d672d400..11866650713f2 100644
> --- a/arch/arm/configs/milbeaut_m10v_defconfig
> +++ b/arch/arm/configs/milbeaut_m10v_defconfig
> @@ -98,8 +98,6 @@ CONFIG_CRYPTO_SELFTESTS=3Dy
>  CONFIG_CRYPTO_AES=3Dy
>  CONFIG_CRYPTO_SEQIV=3Dm
>  CONFIG_CRYPTO_GHASH_ARM_CE=3Dm
> -CONFIG_CRYPTO_AES_ARM_BS=3Dm
> -CONFIG_CRYPTO_AES_ARM_CE=3Dm
>  # CONFIG_CRYPTO_HW is not set
>  CONFIG_DMA_CMA=3Dy
>  CONFIG_CMA_SIZE_MBYTES=3D64

[Severity: Low]
Should milbeaut_m10v_defconfig also add CONFIG_CRYPTO_XTS=3Dm?

With CONFIG_CRYPTO_AES_ARM_BS and CONFIG_CRYPTO_AES_ARM_CE removed,
xts(aes) is only provided by xts-aes-lib when CONFIG_CRYPTO_XTS is enabled.
Unlike omap2plus_defconfig, nothing in milbeaut_m10v_defconfig enables or
selects CONFIG_CRYPTO_XTS, dropping xts(aes) and its self-test coverage.

[ ... ]

> diff --git a/crypto/aes.c b/crypto/aes.c
> index deb97d4c166e4..f122d2b3a9f94 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -739,7 +739,8 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  		.base.cra_name =3D "xts(aes)",
>  		.base.cra_driver_name =3D "xts-aes-lib",
>  		/* 10 above xts(ecb-aes-lib) */
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
> +				      IS_ENABLED(CONFIG_ARM64) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,

[Severity: Medium]
Can setting cra_priority to 510 unconditionally on CONFIG_ARM shadow
hardware AES-XTS offload drivers?

Previously, xts-aes-lib had priority 120 on ARM, while xts-aes-neonbs (250)
and xts-aes-ce (300) only registered when CONFIG_KERNEL_MODE_NEON was
enabled and the required CPU feature was present.

Now xts-aes-lib always gets priority 510 on CONFIG_ARM, even when
aes_xts_crypt_arm() is unavailable and falls back to scalar software XTS.
On non-NEON builds like at91_dt_defconfig, this overrides the DMA
atmel-xts-aes driver (priority 300) and degrades storage encryption.

On NEON-without-CE ARMv7 SoCs, hardware XTS drivers with priority up to 500
that previously beat xts-aes-neonbs (250) are also shadowed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D24
