Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497508;
	b=WGBCSttYmNBQBfaXMe/pgnI8vbAdxvjmzk61zjyr/Gtxt1zIMH+WZfktpCMWjEUm99Bb
	 HqigAmunOaCav+ayz2PwCdZFp8/1DbTSGGkYVMgg4o82doapLzJ9ik/cZsVZYYqq9NC1N
	 n2LahKFytpigryX3PeD+Lrc9jTKATF+Jf3cuiwmU1FuIcntAV/ZfGpjuHQfeAXHKY8q9B
	 0sB1P2dn6h2G1WrLm9rYfdyAivAmI47y3qCoocoim+YVhYAOrTtV0QCeVSS9QTgo+k4MH
	 655TsHH8arXYNPOMjCSK/ud4OAiThZCXLcVVSa0vcqJn2uXV/seXi9Dix/vzZhqVdcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Uiwpru/EYj17FirX2Q6It8q44vLEvsBu7d71X3zKUH8=;
	b=dvyyf/zZrGi1JHj0jfwLaQex3KWyo+hfC5x4Cw/TYsLhxGNnrwp0L22TNFxXT5BYkkpW
	 7jbshedEqufFuIgh4qhFLAyTwle+0QbGXKmjERJ0bjlf4rvGNRSDHRfP2rOLlbpH3u8QI
	 nSP3dFr1DpOYBVU8Sm6nPSbu8aDzNSwo24NxyEYuUTWu6/lMlJBI5VrZu2tTv5e0jZyzn
	 MBQXQtLybvNxuyxUeKnZRSnT1RfcY72s0Jrr6cP8q79xH+Ze+7ALtoa4la4rxmm6qwCG2
	 0Yxs39RdvaugmA+7r5hx1UHTONGtwnZDN4hiUTBVsWOItMQ6fZ2XjOTxjGsMLXoDv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+Y6CZJU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5095606A682;
	Mon, 28 Dec 2026 22:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+Y6CZJU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9BA71F000D9;
	Mon, 28 Dec 2026 22:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497508;
	bh=Uiwpru/EYj17FirX2Q6It8q44vLEvsBu7d71X3zKUH8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j+Y6CZJUYyXLauQ2PkdPm7avYGlb/tllDUY/Pgi75bgUaifeNCR0yNDblnqeHIVUj
	 ChjrafEbfmf18TlFhUfBYRcYXSHn5vJeL5cZKT7PSvKrVAaGX/oPgyzoXUPo0buyrq
	 ub5guI/ZjrkAL/r0ImKA454w8HSmm9XtoLdDQ9bula/V07k5AWNJ39w1SyliCiRDmK
	 ZA16R8tKdhx6AcLkR8gDZNckDJx3JzfUWO6mZGEGXjCQcxTW7/SVVPRN0vPUq3qiLU
	 cxv4xhlKyRIfZ8ZhLWe+hqKZF/fzzT7FUic+uv+kzIgCQ6blSzRgw4jGFgfcSRCF0R
	 Ydg4Z5oX8aBRA==
Message-ID: <sashiko-outbox-290942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 25/40] lib/crypto: arm/gf128hash: Add 64-bit PMULL
 accelerated GHASH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org,
 =?utf-8?b?QnJlbm8gTGVpdMOjbw==?= <leitao@debian.org>, "Nayna Jain" <nayna@linux.ibm.com>, "Paulo
 Flabiano Smorigo" <pfsmorigo@gmail.com>, "Harald Freudenberger" <freude@linux.ibm.com>, "Holger
 Dengler" <dengler@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-26-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-26-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:38:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib/crypto: arm: ghash_preparekey_arch() checks HWCAP_NEON
  before vfp_init()
--

commit 866661fda122ea688cf8458b6038164bcd1747cb
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm/gf128hash: Add 64-bit PMULL accelerated GHASH

This commit adds a 64-bit PMULL accelerated GHASH implementation for 32-bit
ARM using precomputed key powers H^1..H^4 and dispatches ghash_blocks_arch()
to it when PMULL is available.

> diff --git a/lib/crypto/arm/gf128hash.h b/lib/crypto/arm/gf128hash.h
> index c33c8cbe51fe8..786a72e5894f9 100644
> --- a/lib/crypto/arm/gf128hash.h
> +++ b/lib/crypto/arm/gf128hash.h
> @@ -6,13 +6,60 @@

[ ... ]

> +#define ghash_preparekey_arch ghash_preparekey_arch
> +static void ghash_preparekey_arch(struct ghash_key *key,
> +				  const u8 raw_key[GHASH_BLOCK_SIZE])
> +{
> +	struct polyval_elem *h =3D &key->h_powers[0];
> +
> +	static_assert(ARRAY_SIZE(key->h_powers) =3D=3D GHASH_NUM_H_POWERS);
> +	ghash_key_to_polyval(raw_key, h);
> +	/*
> +	 * Check CPU features directly so that the key format doesn't depend on
> +	 * whether gf128hash_mod_init() has run yet.
> +	 */
> +	if (!(elf_hwcap & HWCAP_NEON) || !(elf_hwcap2 & HWCAP2_PMULL)) {
> +		memset(&key->h_powers[1], 0,
> +		       (GHASH_NUM_H_POWERS - 1) * sizeof(key->h_powers[0]));
> +		return;
> +	}

[Severity: Low]
Can checking HWCAP_NEON here leave key->h_powers[1..3] zeroed on a
PMULL-capable CPU if ghash_preparekey() is called early during boot?

On 32-bit ARM, cpuid_init_hwcaps() sets HWCAP2_PMULL during setup_arch(),
whereas HWCAP_NEON is only populated later in core_initcall(vfp_init).

A ghash_key prepared before vfp_init() gets zeroed h_powers[1..3].  Once
subsys_initcall(gf128hash_mod_init) enables have_pmull, ghash_blocks_arch()
dispatches 4-block chunks to pmull_ghash_blocks_p64(), which multiplies
against those zeroed powers and silently produces wrong GHASH digests.

Checking only !(elf_hwcap2 & HWCAP2_PMULL) here avoids the dependency on
vfp_init() while still skipping precomputation on non-PMULL CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D25
