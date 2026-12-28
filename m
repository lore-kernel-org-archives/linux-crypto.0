Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497782;
	b=2Cns+ASX4VZbsdXf8EQc2rr37LuMWATBGNh7oCRYJ4LzYvHS3bCWMwdjNtZb/QzK2NP3
	 hmgi3qax7Fwk6qEbe5lloR7iUAwT12wi0+GY/kfZg4yekxuvLW3H/AfeC/mlA2Z2O5YFj
	 1dMhoEYIuzpWtmpE9f4rCR/FRDY3W529J/WQZ2h3HZu3Xn8nD2Pu/zHoye1/JPMClzaYA
	 olDL9SYZ5Uy/4FO0Xr5sVfPp5nKoAq4sZycCq+bnOTXkQcThKT4EI+R7C1P9OmuJHh8To
	 6MIBiMRWm9VyLa0ou6VK6EkX850qUlDOl6a4zYINKGshdZS7VNypDr0RfDtxg1GSLzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9lvzYHuAY038ns+jEfWwnci6h+Otu0Y0Lc30UJrRz4c=;
	b=CgkRkxQeNnJ3bQBGytjeB/tZZbzMg/yvGem5ri9hPXpda2hTm6L4Q+iD/k0nQY0Te4TK
	 C8SqVaCx/llQUnoUjQGymWeXJWV5VeorYJxCYFAKecNJb3OmiGsFf+diZi9RvEWETS3y6
	 JiGYBZRfiwRQDaN50LZe7pMoHtaS7LLbL9wgFGepmCwdPsm7jip4CG9IajqzlieWPUaxq
	 8N2CW1+uRHHl1F/ie95o/i7xRbFxclM+O4C6hUC2VlaQCvGOkbyjS3fVPr3c1uAT0rtnf
	 AqbDlLA/9w/GXl5lLdF6Ewh++ATbVXq3GLkDunimKX87e3ztnUOwcDPQNiDtG5QmXrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaonWSWl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0AE606A31F;
	Mon, 28 Dec 2026 22:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaonWSWl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86BA41F000D9;
	Mon, 28 Dec 2026 22:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497782;
	bh=9lvzYHuAY038ns+jEfWwnci6h+Otu0Y0Lc30UJrRz4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kaonWSWllfCF4mYum1qid4B8J6FCXSRRmRWxW2RFZxzMVMIPvQ59QVJAxLvLgmvwy
	 2gOJNlNM85rkcYzSZcyuVVDFlwqrb1ZQrgfqig2ZKALxGMfsvdUv2pxUNte7m23Nca
	 PRx3sD4xrQLHEKrelz03qa8oJ77e5CN2IYvD+NqbXzSw02z13r3sFE7tFwKTse8JIU
	 kOacLjD/vwS8TQjW3aYdptMjeVT8bgjP4mnike2P4elsGiQh/2Kk69fpNrMbqoKja/
	 3iCWL9eRDQUOWR1A+Hsskzi4dtPDtbJWUTZyciEzYCLXQJSCHMvVJ2q1XerfxbbFfA
	 LJtD8bbTpzrWA==
Message-ID: <sashiko-outbox-290950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 34/40] lib/crypto: powerpc/aes-cbc: Migrate optimized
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
In-Reply-To: <20261228222145.1157409-35-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-35-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:43:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] lib/crypto: powerpc/aes: non-atomic lvx/stvx RMW outside
  unaligned dst and iv
- [Medium] crypto: aes: unconditional PPC priority 500 shadows PowerPC
  HW CBC offloads
- [Medium] lib/crypto: powerpc/aes: per-block VSX key reconversion in
  softirq/BH CBC
--

commit 4f39bdb7de50053615445aa3f81c0ae1af9142f0
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: powerpc/aes-cbc: Migrate optimized code into library

This commit migrates the PowerPC SPE and POWER8 VSX AES-CBC implementations
into the AES library hooks, removes the corresponding crypto_skcipher
drivers, and raises the priority of cbc-aes-lib and cts-cbc-aes-lib on
PowerPC.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 9050dccacf067..a26deaf15a661 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -654,6 +654,7 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  		.base.cra_driver_name =3D "cbc-aes-lib",
>  		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
>  				      IS_ENABLED(CONFIG_ARM64) ||
> +				      IS_ENABLED(CONFIG_PPC) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_S390) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
> @@ -669,20 +670,14 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  		.decrypt =3D crypto_aes_cbc_decrypt,
>  	},
>  #endif
> -	/*
> -	 * Don't register library-based "cts(cbc(aes))" on architectures where
> -	 * it might block a "better" implementation from being instantiated via
> -	 * the "cts" template.  These exclusions are temporary and will go away
> -	 * as the arch-optimized AES code is migrated into the library.
> -	 */
> -#if IS_ENABLED(CONFIG_CRYPTO_CTS) && \
> -	!IS_ENABLED(CONFIG_PPC)
> +#if IS_ENABLED(CONFIG_CRYPTO_CTS)
>  	{
>  		.base.cra_name =3D "cts(cbc(aes))",
>  		.base.cra_driver_name =3D "cts-cbc-aes-lib",
>  		/* 10 above cts(cbc-aes-lib) */
>  		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
>  				      IS_ENABLED(CONFIG_ARM64) ||
> +				      IS_ENABLED(CONFIG_PPC) ||
>  				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_S390) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||

[Severity: Medium]
Does raising cbc-aes-lib to priority 500 and enabling cts-cbc-aes-lib at
priority 510 unconditionally on CONFIG_PPC shadow PowerPC hardware CBC
offloads on CPUs without SPE or POWER8 vector crypto?

On POWER7+ pSeries, have_vec_crypto stays false so cbc-aes-lib runs generic
C AES, yet it overrides cbc-aes-nx (priority 300).  Similarly, on AMCC
PPC4xx where CONFIG_CRYPTO_LIB_AES_ARCH is disabled, it overrides
cbc-aes-ppc4xx (priority 300).  In both cases cbc(aes) and cts(cbc(aes))
users silently lose hardware offload.

[ ... ]

> diff --git a/lib/crypto/powerpc/aes.h b/lib/crypto/powerpc/aes.h
> index 1e625d4391cb7..f65042c02bcd8 100644
> --- a/lib/crypto/powerpc/aes.h
> +++ b/lib/crypto/powerpc/aes.h

[ ... ]

> @@ -165,6 +172,48 @@ static void aes_decrypt_arch(const struct aes_key *k=
ey, u8 out[AES_BLOCK_SIZE],
>  	}
>  }
> =20
> +#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
> +void aes_p8_cbc_encrypt(const u8 *in, u8 *out, size_t len,
> +			const struct p8_aes_key *key, u8 *iv, bool enc);
> +
> +/* len is always a positive multiple of AES_BLOCK_SIZE here. */
> +static bool aes_p8_cbc_crypt(u8 *dst, const u8 *src, size_t len,
> +			     u8 iv[AES_BLOCK_SIZE],
> +			     const struct p8_aes_key *key, bool enc)
> +{
> +	if (!aes_p8_usable(key))
> +		return false;

[Severity: Medium]
Can returning false here when may_use_simd() is false cause per-block VSX
key-schedule reconversion in softirq and BH-disabled CBC paths?

PowerPC uses the asm-generic may_use_simd() (!in_interrupt()), which is
false in softirq and local_bh_disable() contexts such as IPsec ESP.  When
keys were prepared in process context in VSX format, returning false sends
multi-block buffers into the per-block aes_encrypt()/aes_decrypt() loop,
running rndkey_from_vsx() (and 36 to 52 inv_mix_columns() calls on decrypt)
on every 16-byte block.

On big-endian POWER8 pSeries with CONFIG_CRYPTO_DEV_NX_ENCRYPT, removing
p8_aes_cbc also drops the synchronous cbc-aes-nx fallback that previously
handled these contexts.  Hoisting the VSX-to-generic key conversion out of
the block loop here would avoid reconverting the key schedule per block.

> +
> +	do {
> +		size_t bytes =3D min(len, SZ_4K);
> +
> +		vsx_begin();
> +		aes_p8_cbc_encrypt(src, dst, bytes, key, iv, enc);
> +		vsx_end();

[Severity: High]
Can calling aes_p8_cbc_encrypt() on unaligned dst or iv silently corrupt
adjacent memory via non-atomic lvx/stvx read-modify-write?

Neither cbc-aes-lib (cra_alignmask =3D=3D 0) nor library callers such as
bpf_aes_cbc_crypt() require 16-byte alignment for dst or iv.  For all
encryptions and for decryptions under 128 bytes (including trailing chunks),
aes_p8_cbc_encrypt() uses AltiVec lvx/stvx, which mask the address to a
16-byte boundary and write back surrounding bytes:

lib/crypto/powerpc/aesp8-ppc.pl:aes_p8_cbc_encrypt() {
    ...
	lvx		$outhead,0,$out
    ...
Lcbc_done:
	addi		$out,$out,-1
	lvx		$inout,0,$out		# redundant in aligned case
	vsel		$inout,$outhead,$inout,$outmask
	stvx		$inout,0,$out
    ...
	lvx		$outhead,0,$ivp
	vperm		$ivec,$ivec,$ivec,$outperm
	vsel		$inout,$outhead,$ivec,$outmask
	lvx		$inptail,$idx,$ivp
	stvx		$inout,0,$ivp
	vsel		$inout,$ivec,$inptail,$outmask
	stvx		$inout,$idx,$ivp
    ...
}

Because vsx_begin() does not disable interrupts or synchronize with other
CPUs or DMA, concurrent writes to adjacent bytes within the same 16-byte
block before dst, after dst + len, or around iv are silently overwritten.
Using unaligned VSX stores (like _aesp8_cbc_decrypt8x in the same file)
would avoid touching bytes outside dst and iv.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D34
