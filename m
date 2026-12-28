Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497146;
	b=DP5ZI2qMyb33frvvGdbIo7IRdHRgqOwhK8ihxReLs8mwwb9Xw2HxTNwtFAzkGbG0SYyG
	 yQE3sXVY7J5mPCURn3/7NwVLmmtFWKRCFvCfEdhEJcqKFLb9HjE4vroDdoV15GpnrOYRG
	 qdmfpPdV1RMR5hhyTXLa/kT15NSWwvCi4sPVcbMQluZYgQdZ1ppYqIl/ZKYmqI3bHv2dW
	 Pcs76rE25xQFj22XPFKV63dr1NbLrA3HWOXzwnWqGD+uz+8mV0nhGtc/SNxXny+WiwIWD
	 wZG0xXqBcV3Cd6nxqjMlHuvHTGfC7GACreoGDVFJfYVS/UAxvqUZqhfpzR4Cn2Z6nPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ckq22uw/cr980k1g5+LydIlakSJof1ab+vFnXAJm7LY=;
	b=WT29ztd9FfYcr7iYoH7NMRVGZoOv/1ON0wY0ECn2Bhs5liDA8YenMU94NJMZ8okB3UGc
	 71v96OICnP+LgV6Cnigk3Llexs+xlzMuPDOefbx/3lUjUnNUHUzOn1VQvrEJ0+4kLwGjV
	 4YzgHtYtcIu/nnrsxoqiaJPGtvCoIunNzaeqScTTKMqgS9nwFD21NEST+UKoy6NAXBMXZ
	 pPxmFmjpKbVo3kjKHmA9QMh0B5Bd1d0TePjlTET7z+CwPHAV6MkU+jw042b6kqx1QCwdz
	 DL3oKDvrh2ZgLVzZW7yUO0zpJZMb9fqyG+9vjlvcLOTNVVzNVTHchtyB3eao7mh0GrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll4lUPlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A37606A31F;
	Mon, 28 Dec 2026 22:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll4lUPlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5E5C1F000D9;
	Mon, 28 Dec 2026 22:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497146;
	bh=Ckq22uw/cr980k1g5+LydIlakSJof1ab+vFnXAJm7LY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ll4lUPljlCoyxK4MkehH5y6nwxV0y99FB7LZSHXNse5+dXWh4N/0okFEALavtugAx
	 p1m/tn0twd3wADG9xopj9YIbBKfMIlHrTCZJ+8f8s+vvPdq1EPAhypbsub0mFiUHiq
	 6wEqe48PNe+NaIliGQ4Flu2FCMlObiq0wMUpmHwFML7P9uv9mPFNTU9RKFiSSx2fDu
	 s8lbn6TEs2WFdbTdjwjrFLean2GV4MQZ1+yO78JNRpqLtZz9aGWhGdWQ95yQSaDUHF
	 q5aM/or1e2BdxNKwEa6zhv5fWs3Ab+Dkh4UFo4tDUKLcZXuX9F2Qe9ZYRvecmsIeLF
	 p1lqTlVJFvqVQ==
Message-ID: <sashiko-outbox-290923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/40] lib/crypto: arm/aes-cbc: Migrate optimized code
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
In-Reply-To: <20261228222145.1157409-23-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-23-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:32:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: arm/aes-cbc: static priority 500/510 shadows ARM HW
  accelerators
--

commit 38b75bd6f24a817a1f92cdd73e2b499f01b9e1b8
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm/aes-cbc: Migrate optimized code into library

This commit migrates the ARM CE and NEON bit-sliced AES-CBC and
AES-CBC-CTS implementations from arch/arm/crypto/ into the AES library
under lib/crypto/arm/, raises cbc-aes-lib priority on ARM, and re-enables
cts-cbc-aes-lib on ARM.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 6f420219e3a88..7c918447df015 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -650,7 +650,8 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  	{
>  		.base.cra_name =3D "cbc(aes)",
>  		.base.cra_driver_name =3D "cbc-aes-lib",
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
> +				      IS_ENABLED(CONFIG_ARM64) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
> @@ -672,14 +673,14 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  	 * as the arch-optimized AES code is migrated into the library.
>  	 */
>  #if IS_ENABLED(CONFIG_CRYPTO_CTS) && \
> -	!(IS_ENABLED(CONFIG_ARM) || \
> -	  IS_ENABLED(CONFIG_PPC) || \
> +	!(IS_ENABLED(CONFIG_PPC) || \
>  	  IS_ENABLED(CONFIG_S390))
>  	{
>  		.base.cra_name =3D "cts(cbc(aes))",
>  		.base.cra_driver_name =3D "cts-cbc-aes-lib",
>  		/* 10 above cts(cbc-aes-lib) */
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
> +				      IS_ENABLED(CONFIG_ARM64) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,

[Severity: Medium]
Does raising cbc-aes-lib to priority 500 and enabling cts-cbc-aes-lib at
priority 510 unconditionally on CONFIG_ARM shadow 32-bit ARM hardware
crypto offload drivers?

In lib/crypto/arm/aes.h, aes_cbc_encrypt_arch() and
aes_cbc_cts_crypt_arm() require aes_ce_usable(), which is always false on
ARMv5/v6/v7 CPUs lacking HWCAP2_AES (and all arch hooks are compiled out
when CONFIG_KERNEL_MODE_NEON=3Dn), falling back to scalar CPU AES.

Previously, cbc-aes-ce and cts-cbc-aes-ce (priority 300) registered only
when CE was present, and cbc-aes-neonbs (priority 250) sat below hardware
accelerators.  Now drivers at priority 300-400 (such as ccree, mxs-dcp,
and sun8i-ce) are silently bypassed for callers like dm-crypt and IPsec.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D22
