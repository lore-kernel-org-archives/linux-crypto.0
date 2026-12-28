Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497275;
	b=TSXQ0b+rcSkVyS6OPJKhFH9CFIpmh7z125iI+NCoNfg8Dpii/x29t098fvdiFCa22u8f
	 dlctinKJ5C3KAg8GzI2WnyjcfBGPZcnLqDt0MLf3+t8Ql5LU86SvAj5hYR+eCfera3V9F
	 fWTBM194p0+M1XU1q2nfG4p5/BxqmdUaIs/y4uX4w8r27zJ20dG26MhV7abcEQK18DU5r
	 ISeeMHYmGpMGPGKodfPr5LO9JeVv1bsw8GKBUvS0bl5Tbx3OKPPwtnaTJK1V4L2WSG7fV
	 C1OWCtyFvqgSHj2Skoml9vPp4giQ1bgRDROJtaOghfxGy5O7UBZO/5eYui8H2CgPO0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZocveApQFybU4kNPNKUs38BDsp9VZjjrwOg3vpPLmd0=;
	b=1Ff2eMJ+Gx1Q/yXcStkvntlxQ3mFjBd2g+EMGI8mXefQNcF3c/NmEEz3EPHpGGAM6USa
	 VFl55i+HPenG5EOjESeqxM7KBQgLKmh0Q+6D7snPguihcS006lJLfKD8zNGmlT6kF1K1V
	 PQvVg4Am9z7oLrCjP9sXX0i6xJOx6yiBLr6GB1ZQqLBIWfzl127KLfEoV6C6gwzujwWuO
	 ikqma3KhWphM43CPAfESvFz8c6WMFfp93f8YpvOlX/uagh7ALI+O4RWAMFYbOaSitQ9nx
	 LaxuQUSjE4USWYs4GM0dmP94vrM22207S8R8QXAtlTK8q6hIgWAp3oZciYU8TgOhRpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhN7IHEs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E845C606A31F;
	Mon, 28 Dec 2026 22:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhN7IHEs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4D71F000D9;
	Mon, 28 Dec 2026 22:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497274;
	bh=ZocveApQFybU4kNPNKUs38BDsp9VZjjrwOg3vpPLmd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YhN7IHEsONUDrjOf1W5NKYuei7hiisFApEqmaZToqduBmL+QlfZmSTwlO6aaENPmw
	 xaAFZ42OwmSOzK9ZYYj2pRo3eIOmgrXUXzlchLXFfUvU5gElptuNk2CNQcyW0lCRjn
	 pSgBdfKMznwGQDgNNyDE3F+K/TquaO97Hb6rEiyxbhzw4JdCbQTTB0fi8ZCY4rpBBo
	 FXCBKMnbvTfu2/Csq17MlGwGPVQoLALWFirAFkNTtPfskXXcKq4z4pi/vlbk+CMGnO
	 2H9OuomkRhXAT3CmC4qRgxMcuSW+BcPBdmNH3/CvV5G1R5w0i/vbhuZA2Mp5KpEGWt
	 InnpcddUogwIA==
Message-ID: <sashiko-outbox-290928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/40] lib/crypto: arm64/aes-cbc: Migrate optimized code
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
In-Reply-To: <20261228222145.1157409-14-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-14-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:34:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: unconditional arm64 cbc/cts priority 500/510 shadows
  offload drivers
- [Low] lib/crypto: arm64/aes-cbc: fragmented scatterlists bypass
  bit-sliced NEON
--

commit 23e9c017e8b69c49666fb9fe0c8db8a4e262b9b9
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm64/aes-cbc: Migrate optimized code into library

This commit migrates the arm64 AES-CBC and AES-CBC-CTS implementations from
arch/arm64/crypto/ into the crypto library hooks, widens their length
parameters to size_t, and raises the arm64 priorities of cbc-aes-lib and
cts-cbc-aes-lib.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index ee9630b675342..2b5838f759381 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -649,7 +649,8 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  	{
>  		.base.cra_name =3D "cbc(aes)",
>  		.base.cra_driver_name =3D "cbc-aes-lib",
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_RISCV) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
>  		.base.cra_blocksize =3D AES_BLOCK_SIZE,
> @@ -671,14 +672,14 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  	 */
>  #if IS_ENABLED(CONFIG_CRYPTO_CTS) && \
>  	!(IS_ENABLED(CONFIG_ARM) || \
> -	  IS_ENABLED(CONFIG_ARM64) || \
>  	  IS_ENABLED(CONFIG_PPC) || \
>  	  IS_ENABLED(CONFIG_S390))
>  	{
>  		.base.cra_name =3D "cts(cbc(aes))",
>  		.base.cra_driver_name =3D "cts-cbc-aes-lib",
>  		/* 10 above cts(cbc-aes-lib) */
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_RISCV) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
>  		.base.cra_blocksize =3D AES_BLOCK_SIZE,

[Severity: Medium]
Can raising cra_priority to 500 for cbc-aes-lib and 510 for cts-cbc-aes-lib
unconditionally on CONFIG_ARM64 shadow hardware crypto offload drivers?

Previously, arm64 capped CPU AES-CBC and CTS at 200-300 depending on CPU
features, and disabled cts-cbc-aes-lib.  Offload drivers calibrated below
500 (such as sun8i-ce at 400 or dthev2 at 299) are now overridden by CPU
NEON on non-CE SoCs, or scalar C when CONFIG_CRYPTO_LIB_AES_ARCH is off.

[ ... ]

> diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
> index aca7c819e9ced..ec7c9d5bd123b 100644
> --- a/lib/crypto/arm64/aes.h
> +++ b/lib/crypto/arm64/aes.h

[ ... ]

> +static bool aes_cbc_decrypt_arm64(u8 *dst, const u8 *src, size_t cbc_len,
> +				  u8 iv[AES_BLOCK_SIZE],
> +				  const struct aes_key *key, size_t cts_len)
> +{

[ ... ]

> +	while (aesbs_key_buf && blocks >=3D 8) {
> +		size_t n =3D min(blocks, SZ_4K / AES_BLOCK_SIZE);
> +		u8 *bs_key =3D aesbs_lock_key_buf();
> +
> +		scoped_ksimd() {
> +			aesbs_convert_key(bs_key, key->k.rndkeys, key->nrounds);
> +			aesbs_cbc_decrypt(dst, src, bs_key, key->nrounds, n,
> +					  iv);
> +		}
> +		aesbs_unlock_key_buf(bs_key);
> +
> +		dst +=3D n * AES_BLOCK_SIZE;
> +		src +=3D n * AES_BLOCK_SIZE;
> +		blocks -=3D n;
> +	}
> +	if (blocks || cts_len) {
> +		scoped_ksimd() {
> +			if (blocks) {
> +				neon_aes_cbc_decrypt(dst, src,
> +						     key->inv_k.inv_rndkeys,
> +						     key->nrounds, blocks, iv);

[Severity: Low]
Does the blocks >=3D 8 threshold in aes_cbc_decrypt_arm64() cause fragmented
scatterlists to bypass bit-sliced NEON on non-CE arm64 CPUs?

The removed cbc-aes-neonbs driver set walksize to 8 * AES_BLOCK_SIZE so
skcipher_walk_next() coalesced small segments into 8-block chunks.
AES_CRYPT_SG() in crypto/aes.c uses a 4 * AES_BLOCK_SIZE bounce buffer, so
segments under 128 bytes fall back to plain neon_aes_cbc_decrypt().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D13
