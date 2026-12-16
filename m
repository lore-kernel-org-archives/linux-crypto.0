Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421637;
	b=A2qXX/83/6tiPhpmTAcAopMVbXXTci2KvKkH6V5daJk8WwoGHfZtqANCdtbaHWNT6Fqm
	 u8O8TONUf7YxyjwjEWOPr1ZMAixVeYLxrpZi2MHKWGimmZt6RjYdLirHBj16lCY1VC8aG
	 oNkwTI/xXI671obJ1rBqLRn54Sq5FCMmHRYSTALxnpdFfdItgBAcbJdffeBqazPGpguyZ
	 Z5dKs77EEjE3VlUiVOewD43nq1KM+3aYRpHIL33OXmpseDRUY5XnflBlQXczeV98kTqtX
	 WHCTB9/KWdSRnb+svZTdFvs0uJ4JRP9a7onOagPUb363iWGrl3kf/dhIq+qcizvCY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GV+1pztcGBlAEiz6WcYrHjfWFSGto3kogXjb+E4BYpQ=;
	b=YALLC+70toqc8SMhSFqMYoWCeDxwingEDZIKwvtduENnnEblyE2edVD7gU0luxqaVRtx
	 eZnPXZavgOxIffRuUSD39RkDBbJVDVecqitTuO6gXf567WQkOT0wHAZ3L6+t1JMx4Dk2S
	 BwqEL0FvRluLwnr4oWnhvJsJKWMkQmgTCHXrE31+GNHJDyLISCDYfoW43OZ9DktWRgpi4
	 +aqEzNbqqvQyya/thyS8M0380nAD5iDua5Zs2FKcBXyX4x413QRFxncRzDudw8X8XeZ/D
	 JmCd8YEw42bdZ2b2MyiNn2RBMKVETHOb84wO99iQ32mGz4ZVaOLRYUHPIGTAEb9zrdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1omhS5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E47606A31D;
	Wed, 16 Dec 2026 11:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1omhS5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16431F00936;
	Wed, 16 Dec 2026 11:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421637;
	bh=GV+1pztcGBlAEiz6WcYrHjfWFSGto3kogXjb+E4BYpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1omhS5D1LzqcDCbDn7jC4B0DcjNJ3WJQZMG1OcKoUa7fX66xN3RbpgdAfl3OtCVa
	 hlLnEulytkXyMj4TKwcdAxOntZRPbWLyQ4i4ovfp2YqfodVd0YDtNdTkVnnLD2roPj
	 Uw2NAe9wj3yLqoOLZkwKBLK+RtXmkR/7BPxBqX3R5cY5vJyalV8KIicOJy8P2Nvqjb
	 DnI6QIiw0wLabJsGSB3BxHSVj+AfuXjSyYQAubUIs8jHE3XocazET5e/GOveFrlKbJ
	 mkU59wNYzbnGN0jB7QuMA/BuY2ibGcui6QhEB7LjNKe1lBcqI9gnOjqLYkKxeBf3R6
	 +Hq8v/rpew9oQ==
Message-ID: <sashiko-outbox-272922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] crypto: sun8i-ce - enable hmac(sha256) on H6/H616
Reply-To: sashiko-reviews@lists.linux.dev
To: "Woradorn Laodhanadhaworn" <woradorn.laon@gmail.com>, "Corentin Labbe" <clabbe.montjoie@gmail.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Chen-Yu
 Tsai" <wens@kernel.org>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Samuel
 Holland" <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-hmac-v1-4-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216-hmac-v1-4-c8228105579b@gmail.com>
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
Date: Wed, 16 Dec 2026 11:47:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] crypto: sun8i-ce: hmac(sha256) priority 300 shadows SIMD
  hmac-sha256-lib
- [Low] crypto: sun8i-ce: commit message compares HMAC-SHA256 to itself
- [Low] crypto: sun8i-ce: missing HMAC_SHA256 case in
  sun8i_ce_hash_prepare()
- [Low] crypto: sun8i-ce: unzeroed HMAC key on DMA error in
  sun8i_ce_hash_prepare()
--

commit 463861702cec7e7fd1e0b851062a952ff53f44f6
Author: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>

crypto: sun8i-ce - enable hmac(sha256) on H6/H616

This commit enables hardware-accelerated hmac(sha256) support for the
Allwinner H6 and H616 Crypto Engine variants.

> The H6/H616 CE computes HMAC-SHA256 using the same hardware pipeline as
> HMAC-SHA256.

[Severity: Low]
This sentence compares HMAC-SHA256 to itself; should the second
occurrence be HMAC-SHA1?

> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/=
crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> index 41d58982e03f2..380a6a2deb344 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c

[ ... ]

> @@ -638,6 +638,39 @@ static struct sun8i_ce_alg_template ce_algs[] =3D {
>  		.do_one_request =3D sun8i_ce_hash_run,
>  	},
>  },
> +{	.type =3D CRYPTO_ALG_TYPE_AHASH,
> +	.ce_algo_id =3D CE_ID_HASH_HMAC_SHA256,
> +	.alg.hash.base =3D {
> +		.init =3D sun8i_ce_hash_init,
> +		.update =3D sun8i_ce_hash_update,
> +		.final =3D sun8i_ce_hash_final,
> +		.finup =3D sun8i_ce_hash_finup,
> +		.digest =3D sun8i_ce_hash_digest,
> +		.export =3D sun8i_ce_hash_export,
> +		.import =3D sun8i_ce_hash_import,
> +		.init_tfm =3D sun8i_ce_hash_init_tfm,
> +		.exit_tfm =3D sun8i_ce_hash_exit_tfm,
> +		.setkey =3D sun8i_ce_hmac_setkey,
> +		.halg =3D {
> +			.digestsize =3D SHA256_DIGEST_SIZE,
> +			.statesize =3D sizeof(struct sha256_state),
> +			.base =3D {
> +				.cra_name =3D "hmac(sha256)",
> +				.cra_driver_name =3D "hmac-sha256-sun8i-ce",
> +				.cra_priority =3D 300,

[Severity: Medium]
Does setting cra_priority to 300 shadow the arch-accelerated
hmac-sha256-lib implementation from crypto/sha256.c?

Because CONFIG_CRYPTO_DEV_SUN8I_CE_HASH selects CRYPTO_SHA256,
hmac-sha256-lib (also priority 300) registers first.
__crypto_register_alg() prepends newer entries and __crypto_alg_lookup()
requires a strictly higher priority, so hmac-sha256-sun8i-ce wins the tie.

On H6/H616 this demotes ahash hmac(sha256) callers such as IPsec from
inline ARM64 SIMD.  Incremental callers fall back to hmac-sha256-lib
while paying a full memset() per init and holding CE runtime PM active,
and digest() calls incur kthread wakeup, ce->mlock, DMA mapping, and IRQ.

[ ... ]

> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypt=
o/allwinner/sun8i-ce/sun8i-ce.h
> index c438cdb6af71b..b8311f24744bc 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h

[ ... ]

> @@ -76,7 +77,8 @@
>  #define CE_ID_HASH_SHA384	4
>  #define CE_ID_HASH_SHA512	5
>  #define CE_ID_HASH_HMAC_SHA1	6
> -#define CE_ID_HASH_MAX		7
> +#define CE_ID_HASH_HMAC_SHA256	7
> +#define CE_ID_HASH_MAX		8

[Severity: Low]
Should CE_ID_HASH_HMAC_SHA256 also be handled in the software-padding
switch in sun8i_ce_hash_prepare()?

drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c:sun8i_ce_hash_prepare() {
	...
		case CE_ID_HASH_SHA256:
		case CE_ID_HASH_HMAC_SHA1:
			j =3D hash_pad(bf, 2 * bs, j, byte_count, false, bs);
			break;
	...
}

Current H6 and H616 variants set hash_hardware_padding, so this path is
not hit today, but sun8i_ce_register_algs() only rejects software-padded
HMAC on ESR_H6.  Any other variant without hardware padding enabling
CE_ALG_HMAC_SHA256 would leave j at 0 and fail every request with -EINVAL.

[ ... ]

> @@ -384,6 +386,7 @@ static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_=
id)
>  {
>  	switch (ce_algo_id) {
>  	case CE_ID_HASH_HMAC_SHA1:
> +	case CE_ID_HASH_HMAC_SHA256:
>  		return true;
>  	default:
>  		return false;

[Severity: Low]
Can sun8i_ce_hash_prepare() leave HMAC key material unzeroed in rctx on
DMA mapping failure?

When sun8i_ce_hash_is_hmac() is true, sun8i_ce_hash_prepare() copies
tfmctx->ipad and tfmctx->key into rctx before dma_map_single().  If
mapping ipad fails it jumps to err_unmap_result, skipping memzero_explicit()
on both; if mapping key fails it jumps to err_unmap_ipad, skipping key.

Callers such as algif_hash free the request via sock_kfree_s() without
zeroing it, leaving up to 64 bytes of copied key material in freed slab
memory.  Zeroing rctx->key and rctx->ipad unconditionally on the error
path would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-hmac-v1-0-=
c8228105579b@gmail.com?part=3D4
