Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497364;
	b=2qqZWpBIuILoTDgQJoLgCKwDUAdqtMEFzOf2/pbLmI1zQJru4aaz+zka1P7glwiMHR7r
	 /Zmn2WWuGcvpuQsxOCoa/ZC2B3vCYHN7YBrSGbFQvuAPTXzdJqkpMQu3qLQFTGRnZ1Bku
	 ejRBPacN6gWNuEB/9hS3Pb4GDGZllwe/QcjN4akp1BmbWZhAtYWtb1H/3sWWQspbKR/D5
	 W9mNkIhCA8EXlp44ff8JE9ooULQ8/TD/RHCpY4OyusDZ8r0aQPE9MiUwMgaFQbwGVpxId
	 XyGOOdZyMLe8rT7Yk3sMo1EP8hy4g1olsQpQ61WfZZ6ZrTRJXxA6/jzq/sXnN/bdnZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RKCnfTSti7z4vfJJhSomVfCxe/vCGSAwjCkcnvgGUEw=;
	b=dnG1MV0fUj6Ws77IaH513215l0RrCPipGWmIFUi9qZ7sUjqgMKjcxdawo7N3sM4xtbua
	 /0XeTwGka9hEVYBgAoh6uSobB3dgl66POikcMgBOfnElEj1Ky8VkoXhm67pK1ll5R/+Bu
	 lpp7f3Loz96sROnd5g+MQ8wKsaSRPo4n9bZ6JEV0JfQlcABye/jR02OYz1IFpbyz8++2p
	 1SB/lKu3N7AmncvolAEpQbdH3bf8ojA18yj7E3/PSV7yAEqjfzD05mBvIvHX2AA4N8xbq
	 EjXkHfrj4ETvmmFfYOVcVeuk+QjQzZgIJUbkh2ooHF5y0Gidy9o1snL+7FGcNuXKnMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVaZpQTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B10606A31F;
	Mon, 28 Dec 2026 22:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVaZpQTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BFB1F000D9;
	Mon, 28 Dec 2026 22:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497364;
	bh=RKCnfTSti7z4vfJJhSomVfCxe/vCGSAwjCkcnvgGUEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hVaZpQTscXxqDeWW+viArLo2sRM9QT8Hceyo4OruHpMLDDgZqs/kYxpkW6Ihc/5/x
	 APV4esNn/10AP2XCGGgwdAB+pgM/3gEMwmHuhpSDzurNODi0UkJl6QslCpSlBxXLWY
	 4KnZLHPUdFdJ9fSJEvIdRysuP2ognNxu/iJo2YhuXRDrS5BGLzerRXRtcOypv4y7T8
	 XRmfy8yspcGTczU2SpXQ84zc+h9KfxZQApCFEy3VSoa+GLpOgoEss6uY7yZBBv7UrY
	 8XCv+2C9QP7ncbAr75eYR3DpP9cAt6fKtyUXxIUrk4w/W/k3u1rKyMBBnjhQ7Voki2
	 7m4LeEStCiDRw==
Message-ID: <sashiko-outbox-290936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/40] lib/crypto: arm/aes-ecb: Migrate optimized code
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
In-Reply-To: <20261228222145.1157409-22-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-22-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:36:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: aes: priority 500 on ARM overrides HW AES-ECB offload
  drivers
--

commit bdee98ba2bcccea49042a062abe3cadaa56273a1
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm/aes-ecb: Migrate optimized code into library

This commit replaces the 32-bit ARM ecb-aes-ce and ecb-aes-neonbs skcipher
implementations with AES-ECB library hooks in lib/crypto/arm/aes.h and rais=
es
ecb-aes-lib's priority to 500 on ARM.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 6acce3c3cd201..6f420219e3a88 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -631,7 +631,8 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  	{
>  		.base.cra_name =3D "ecb(aes)",
>  		.base.cra_driver_name =3D "ecb-aes-lib",
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
> +				      IS_ENABLED(CONFIG_ARM64) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,

[Severity: Medium]
Does setting ecb-aes-lib's priority unconditionally to 500 on CONFIG_ARM
override 32-bit ARM hardware AES-ECB offload drivers when NEON or AES-CE is
unavailable?

In lib/crypto/arm/aes.h, the ARM ECB hooks are only built under
CONFIG_KERNEL_MODE_NEON and fall back to scalar AES when aes_neon_usable()
is false.  Previously, ecb-aes-lib had priority 110 on ARM while ecb-aes-ce
(300) and ecb-aes-neonbs (250) registered only when supported by the CPU.

On non-NEON 32-bit ARM systems or CONFIG_KERNEL_MODE_NEON=3Dn builds with a
hardware crypto engine such as ecb-aes-dcp (priority 400), ecb(aes) now
silently selects scalar software AES over hardware offload.  ARMv7 systems
without AES-CE also switch from hardware offload to bit-sliced NEON.

Consider setting ecb-aes-lib's priority based on CONFIG_KERNEL_MODE_NEON and
runtime CPU feature availability instead of hardcoding 500 for all CONFIG_A=
RM
builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D21
