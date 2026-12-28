Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497617;
	b=H3dImfjX2HVx1tGDux3QoiQbvoo8wWlhYau4Ci5AQ15VCcG8wjdy0d1euZ58ySqgpzW6
	 ez6h1JVazNIYh7MCpMGRP4/ouGjlxWAirtzkbnFFO+2TojwglDDgO4+GNh1OJj8znYMGj
	 wDjrp+onVNAyiLDf5O5ICXQWyN68rsi/MhxOw21NuqHvWb1GLSrAhRrM+EzdLVGhdfKLW
	 wUTMiH6gbhwYELYtRXvcAILeUNZyL+nfZjWZjfpai4pKPJoHQl+C2HvtXytnyqE93QUrM
	 ldBpiLZHvEa+DxrNY9aH/TZ6RJRtaMuwNOJFdVuTmYsjbRRulttLChKPxGCrrGSGeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yOMhgzlIcxH4pny0ZQPiBpPnXaZgzZcre87ZTtjuYkk=;
	b=a42/6vtBSbCzqUqc5nz1Mw4Lst7qvhsGVY4Hv6EfLnDvpnM3GW22EcQzCdh1hwvDkDwQ
	 7yjRjMU8Z2+w5kHScREJ1U6Eiuhbiwp1YL3bR9kOrxtHeu/ZFQGrHkN+DrtqepFCydtc9
	 OwN1rd/FtFF4AzNgKwUBoTZso4QsndkLrfFMcScKro8T0DJLcOeyaLFXItqd3Kof4dwm+
	 OrBOinTf04gznsvlqSKvTU0sZJUnbljkX0z/5dejj0xcxU/RXeHLek+qDLjfIz1ROoZT/
	 24IbhyrnmQQs7e5nFbs2QIJZa8S3TLxB2yfzFJvSuIT9r2NGrlz6vZUGf2ECxVH2YIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USFvN7CS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097F1606A68E;
	Mon, 28 Dec 2026 22:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USFvN7CS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2291F000DC;
	Mon, 28 Dec 2026 22:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497616;
	bh=yOMhgzlIcxH4pny0ZQPiBpPnXaZgzZcre87ZTtjuYkk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=USFvN7CS8AuEaUHb6dEqhWiZvGXuqTJEhUipoyYWfoVrxnpFvsNsZXxrg3J7m31cq
	 yxyUS2LUpKk2wcx4bwZKn+9FGV7avIzDch/l+B1JNAYWeUoV+Sqdy9n4OfkgQmdPTm
	 4j0Sw83lggUgpB1aIcRSlDgv9HQcTyNeQ2Qfe3gPvoc4eW21MCZ550pL3qataIu2Me
	 EWK4HikaWuvr1LsuvPAcBOK7VYiMfOrK2htngi1rOkE15/yNXIkLszWNoIk1dLi3PG
	 dwNvKIut+twOO2248LztLb3VWkm75ncXXsXVyIyd8vTrW/IoGFvJtqbz5PR1t2oKhP
	 fwCwUvwXWSTIg==
Message-ID: <sashiko-outbox-290947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 33/40] lib/crypto: powerpc/aes-ecb: Migrate optimized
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
In-Reply-To: <20261228222145.1157409-34-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-34-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:40:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: aes: ecb-aes-lib priority 500 shadows non-SPE PowerPC
  HW drivers
--

commit b1dc24c2455dfbab7edfe9fcf80cd4542d4d71e8
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: powerpc/aes-ecb: Migrate optimized code into library

This commit migrates the PowerPC SPE AES-ECB implementation from
arch/powerpc/crypto/aes-spe-glue.c into the AES library hooks in
lib/crypto/powerpc/aes-spe.h and raises ecb-aes-lib's priority on
CONFIG_PPC.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index b2a7fb538add6..9050dccacf067 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -633,6 +633,7 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  		.base.cra_driver_name =3D "ecb-aes-lib",
>  		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
>  				      IS_ENABLED(CONFIG_ARM64) ||
> +				      IS_ENABLED(CONFIG_PPC) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_S390) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||

[Severity: Medium]
Does raising ecb-aes-lib to priority 500 on all CONFIG_PPC builds shadow
hardware ecb(aes) drivers on non-SPE PowerPC platforms?

In lib/crypto/powerpc/aes.h, only CONFIG_SPE includes aes-spe.h and defines
aes_ecb_encrypt_arch() and aes_ecb_decrypt_arch().  Other PowerPC builds
fall back to per-block aes_encrypt()/aes_decrypt() calls (generic C AES on
PPC4xx and POWER7, or per-block VSX toggling on POWER8+).

At priority 500, ecb-aes-lib overrides priority-300 hardware drivers such as
ecb-aes-nx (drivers/crypto/nx/nx-aes-ecb.c) and ecb-aes-ppc4xx
(drivers/crypto/amcc/crypto4xx_core.c).  Should this check
IS_ENABLED(CONFIG_SPE) instead of IS_ENABLED(CONFIG_PPC)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D33
