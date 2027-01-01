Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813176;
	b=w5SDvis2gSQ38O+9muj0lmbbmE0CvRqSp85/m1glab2ztuEfmNCZ7dNYWrB4q82ZFcIl
	 /FAfO5163SPcIZfchErgDqrIxZuj1g7LNude0DBHMd+KYgzmnv608mIJBOzYAr5xmG+e6
	 aFDipE6Y/6rF6WoHFRM0+8GJ4zfUKU6hn/u+0hCKSUp+GgMnPwXUx4YLeeo8njQZ+I156
	 L4s0W0EPlkjMvAOastAvNElj8YHe3ulng9qGL3qge93X/ZGLukjLMt0sG6QjHPyrUV43F
	 BUGkd8AnC6RlEnYvQ1usePyQVqJgHRLrLAIPM3eZURodxrBucevimBNqdOGb4EPrWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KsCIi1y/QPyNCM4m05+g++95DRQuPPhumIbqmyi1b7I=;
	b=EgE9plTXx7TIDDEJ4QQHrsWpK0g1NiGj3eHWlGldO+Ltsj6XMdf9LeXBJLtrLOLZa6r2
	 yiUdtsz1aMrA6W1IfStThsozJ172ihpbqmJ11tOWW0L1l4uSNi+1s1C1LRY+5ruE1zGeI
	 QL5sTrBOmjzH2Ep8Vm1Y50WNkUQs6lSwhkJR5uX6Z+CEMRr3a9BHN7Ix6j+8Dm0KPNZkJ
	 6uJFO9Rj/Eyso6yV8ayn8KG6DR3ir0kB48bpan6kqnQUXN+pWxU4ScTTwBElYkW0iIjkm
	 UMVkHayfkM0T0ZyWVjdt2kxSnonrJkWID5XzOwFEUmvtevhtApy4u5siemZIZvpIj2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kkH/6QVg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF9C606A693
	for <linux-crypto@vger.kernel.org>; Fri,  1 Jan 2027 14:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkH/6QVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC6D1F000C4;
	Fri,  1 Jan 2027 14:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798813176;
	bh=KsCIi1y/QPyNCM4m05+g++95DRQuPPhumIbqmyi1b7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kkH/6QVgi//+vNnBItHJ/7epB3Iw2ls/WbmpiBVvabLAIxv9h3v9bwI8xO7hFgTbq
	 6OT3Puvolqf0YowRe5snl1ArUMr/doIFPBa6lPEtjlqoEfV8gSP3dAxQLxl77fU50X
	 7P0CJhRHCLId0ZHw/GMC/filtV7wtMD6TIUjtfy9nJCKZqZROEw8aaorUOrZ6Akk2D
	 svbSCi8unB2Ue4fpHk//qnpyqmfkcgBa5jotVzsPAqHBJZU0MX8HnSWO1uLueouwjn
	 X82kXEhUIw5A221zh4FcBjwzTvbHwVEaWF8in/0Y+FeVWPdvAOJfg+yvTr92o8ttIC
	 A7WC2yEnG2qkQ==
Message-ID: <sashiko-outbox-294764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: caam - check and unmap protected_key DMA
 mapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>, horia.geanta@nxp.com, pankaj.gupta@nxp.com, sahil.malhotra@nxp.com, herbert@gondor.apana.org.au, davem@davemloft.net
Cc: meenakshi.aggarwal@nxp.com, gaurav.jain@nxp.com, linux-crypto@vger.kernel.org
In-Reply-To: <20270101140705.3171874-1-junlin_0118@163.com>
References: <20270101140705.3171874-1-junlin_0118@163.com>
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
Date: Fri, 01 Jan 2027 14:19:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] crypto: caam: dynamic protected_key DMA remap in
  paes_skcipher_setkey()
- [Low] crypto: caam: paes_skcipher_setkey() sets internal
  CRYPTO_TFM_NEED_KEY flag
--

commit b751d463be181b12a7c5cf773fda9a07e20016df
Author: Junlin Li <junlin_0118@163.com>

crypto: caam - check and unmap protected_key DMA mapping

This commit checks dma_mapping_error() when mapping ctx->protected_key in
paes_skcipher_setkey(), tracks the mapped length in struct caam_ctx, and
unmaps prior mappings on repeat setkey() calls and in caam_exit_common().

> diff --git a/drivers/crypto/caam/caamalg.c b/drivers/crypto/caam/caamalg.c
> index ddbd60cf3b3c1..9c5fce197c55f 100644
> --- a/drivers/crypto/caam/caamalg.c
> +++ b/drivers/crypto/caam/caamalg.c

[ ... ]

> @@ -823,17 +826,29 @@ static int paes_skcipher_setkey(struct crypto_skcip=
her *skcipher,
>  	dma_sync_single_for_device(jrdev, ctx->key_dma, keylen, DMA_TO_DEVICE);
>  	ctx->cdata.key_dma =3D ctx->key_dma;
> =20
> +	pkey_len =3D ctx->cdata.plain_keylen;
>  	if (pkey_info->key_enc_algo =3D=3D CAAM_ENC_ALGO_CCM)
> -		ctx->protected_key_dma =3D dma_map_single(jrdev, ctx->protected_key,
> -							ctx->cdata.plain_keylen +
> -							CAAM_CCM_OVERHEAD,
> -							DMA_FROM_DEVICE);
> -	else
> -		ctx->protected_key_dma =3D dma_map_single(jrdev, ctx->protected_key,
> -							ctx->cdata.plain_keylen,
> -							DMA_FROM_DEVICE);
> +		pkey_len +=3D CAAM_CCM_OVERHEAD;
> +
> +	if (ctx->protected_key_dma_len) {
> +		dma_unmap_single(jrdev, ctx->protected_key_dma,
> +				 ctx->protected_key_dma_len, DMA_FROM_DEVICE);
> +		ctx->protected_key_dma_len =3D 0;
> +	}
> +
> +	dma_addr =3D dma_map_single(jrdev, ctx->protected_key, pkey_len,
> +				  DMA_FROM_DEVICE);

[Severity: Low]
Could ctx->protected_key be mapped once in caam_init_common() and unmapped
in caam_exit_common() instead of unmapping and remapping on every
paes_skcipher_setkey() call?

Commit bbf2234494af ("crypto: caam - fix DMA API leaks for multiple
setkey() calls") already moved the other per-tfm DMA buffers (sh_desc_enc,
sh_desc_dec, and key) into that single init/exit lifecycle.

Because the CPU never accesses ctx->protected_key, mapping it once at tfm
init (with DMA cacheline separation, DMA_BIDIRECTIONAL, and
DMA_ATTR_SKIP_CPU_SYNC) or using a per-request scratch buffer avoids
protected_key_dma_len tracking, conditional unmapping, and rollback state.

> +	if (dma_mapping_error(jrdev, dma_addr)) {
> +		ctx->protected_key_dma =3D 0;
> +		ctx->cdata.protected_key_dma =3D 0;
> +		ctx->is_blob =3D false;
> +		crypto_skcipher_set_flags(skcipher, CRYPTO_TFM_NEED_KEY);
> +		return -ENOMEM;
> +	}

[Severity: Low]
Should paes_skcipher_setkey() set CRYPTO_TFM_NEED_KEY directly here?

CRYPTO_TFM_NEED_KEY is managed by the crypto core, and
crypto_skcipher_setkey() in crypto/skcipher.c already calls
skcipher_set_needkey() whenever cipher->setkey() returns a non-zero error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101140705.3171=
874-1-junlin_0118@163.com?part=3D1
