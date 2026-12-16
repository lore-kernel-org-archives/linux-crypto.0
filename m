Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421621;
	b=b7GA/a/CvHskzlBGSwAKah/q+5Nwx7Ja53myc+8lFyOsG8/qGkm2LWx4GIlTsC0HQ7Oc
	 yx1DG6x2jAeE8Uh7tNd31CEWJUkRPDGyEXQRrKjxogkLDwhxPf+jukjiOT4hYGYw/DjJM
	 N3TNJ3+s2h3TEMXB61pN7CQkjldrv8vjLudcab93srSvhRMm65KOyCFSDpmBztVw8RAVD
	 +arRZxJ/BPJhLpFDGKt4vjHwLHYYZmCIEx4ejAs/pSwWKZCmy/A3vBPP+DCJ6WCpqRIQy
	 SR3qQM6XB6jn2gw8ijfvxpUseSx4IUbM8DaTr+Z7tgcmEcX+MtDIBJe3yZo/ThvLE1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k/eJJrxwrY9jZ00GUIXHTPRYRz4eG9WejQ/RubXQYtw=;
	b=Z0aDY3iWANlji56DbIlxwbZfYez+nzF1saAScaGIM/V6H2QJnc6sUxlTHCNQymSzsWif
	 6/AwJFr13i4Fh5S+0x5MvNONj4GWAS8ufgTIL1/rwOPh43LkKDstrTZY+tNhtdfcAVSrt
	 yRenLl7gIAkSDEUIOvXQmG4aiQW210v4X/NIlJuiN0w/a1eEKGLsYTsMTUsDcPKcP1pWK
	 CTfUkZXJZ1tsezStpKWlAx1LcYXu2E+NykPQc0Gz0IKN/HIw44Zc7ECi6VKKvPdkjyIZV
	 R1ycuELyrtOYzdN/u5b+K4hgYYEvGbixTRZ3863KKX3apGHqUIqk1ImNbTl67SDhMVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqEArdRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC68606A31D;
	Wed, 16 Dec 2026 11:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqEArdRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66611F00936;
	Wed, 16 Dec 2026 11:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421621;
	bh=k/eJJrxwrY9jZ00GUIXHTPRYRz4eG9WejQ/RubXQYtw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dqEArdRq2eZ2lYlETpCA4AFDNa2v/viLVQUAGLgWlXgvZyXeO+ILyihGNr+mn9rZU
	 sZ+ip3tb5PfjBQ950SBy1qMrUeZvSApEEsY0tUP0v9LtEZWUla4iy8jBHeIpIDOpvK
	 BeDq4JS+tsHqGnkrinPysLpjqdbfBDZGucGwxmG0hFAdUGWalleKh5S9gLK1Afp/sa
	 V0qVQx5OCDTL5XvDrHIkxqqlgY1kWdAeqx3i/D+oDgWDcq1gU6RiVEc3/ls0FkQWJy
	 sha7fM6F1ofCPqaIrIQTRK74d/SdrH0FPRRqPj0AkQopCL4yQSPXobsqsfrvW24K3x
	 esRRzldj1rtAQ==
Message-ID: <sashiko-outbox-272921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] crypto: sun8i-ce - enable hmac(sha1) on H6/H616
Reply-To: sashiko-reviews@lists.linux.dev
To: "Woradorn Laodhanadhaworn" <woradorn.laon@gmail.com>, "Corentin Labbe" <clabbe.montjoie@gmail.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Chen-Yu
 Tsai" <wens@kernel.org>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Samuel
 Holland" <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-hmac-v1-3-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216-hmac-v1-3-c8228105579b@gmail.com>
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
Date: Wed, 16 Dec 2026 11:47:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: sun8i-ce: uncleared HMAC key on DMA error in
  sun8i_ce_hash_prepare()
--

commit 462249e006569ecb47b915c67c434a9063694f60
Author: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>

crypto: sun8i-ce - enable hmac(sha1) on H6/H616

This commit adds hardware-accelerated hmac(sha1) support for the Allwinner
H6 and H616 Crypto Engine, passing the inner padded key in the first SG
entry and the block-sized key via t_ctr.

> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/=
crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> index e7f8cbbd6d867..af14445410880 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c

[ ... ]

> @@ -403,6 +438,34 @@ static int sun8i_ce_hash_prepare(struct ahash_reques=
t *areq, struct ce_task *cet
>  	byte_count =3D areq->nbytes;
>  	j =3D 0;
> =20
> +	if (hmac) {
> +		memcpy(rctx->ipad, tfmctx->ipad, bs);
> +		memcpy(rctx->key, tfmctx->key, bs);
> +
> +		rctx->ipad_len =3D bs;
> +		rctx->addr_ipad =3D dma_map_single(ce->dev, rctx->ipad, rctx->ipad_len,
> +						DMA_TO_DEVICE);
> +		cet->t_src[0].addr =3D desc_addr_val_le32(ce, rctx->addr_ipad);
> +		cet->t_src[0].len =3D cpu_to_le32(rctx->ipad_len / 4);
> +		if (dma_mapping_error(ce->dev, rctx->addr_ipad)) {
> +			dev_err(ce->dev, "DMA error on ipad\n");
> +			err =3D -EINVAL;
> +			goto err_unmap_result;
> +		}
> +
> +		byte_count +=3D rctx->ipad_len;
> +
> +		rctx->key_len =3D bs;
> +		rctx->addr_key =3D dma_map_single(ce->dev, rctx->key, rctx->key_len,
> +						DMA_TO_DEVICE);
> +		cet->t_ctr =3D desc_addr_val_le32(ce, rctx->addr_key);
> +		if (dma_mapping_error(ce->dev, rctx->addr_key)) {
> +			dev_err(ce->dev, "DMA error on key\n");
> +			err =3D -EINVAL;
> +			goto err_unmap_ipad;
> +		}
> +	}

[ ... ]

> +err_unmap_key:
> +	if (hmac) {
> +		dma_unmap_single(ce->dev, rctx->addr_key, rctx->key_len,
> +			DMA_TO_DEVICE);
> +		memzero_explicit(rctx->key, rctx->key_len);
> +	}
> +
> +err_unmap_ipad:
> +	if (hmac) {
> +		dma_unmap_single(ce->dev, rctx->addr_ipad, rctx->ipad_len,
> +			DMA_TO_DEVICE);
> +		memzero_explicit(rctx->ipad, rctx->ipad_len);
> +	}
> +
>  err_unmap_result:

[Severity: Low]
Can rctx->ipad or rctx->key be left uncleared on a DMA mapping error?

Both buffers are copied from tfmctx before either is mapped.  If
dma_map_single() fails for rctx->ipad, the jump to err_unmap_result
skips memzero_explicit() on both buffers; if it fails for rctx->key,
err_unmap_ipad leaves rctx->key uncleared.

Since sun8i_ce_hash_run() returns immediately on prepare errors and
ahash_request_free() frees the request with kfree(), the key material
remains in the freed buffer.  Moving the memzero_explicit() calls to
err_unmap_result would cover both error paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-hmac-v1-0-=
c8228105579b@gmail.com?part=3D3
