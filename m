Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245674;
	b=0b1ow7WwemxAR6Njw4wEgl5J732sTED39oM/cyyXoAvnVTmmzh5PZLKgMyQdvhVslGFA
	 rmxqd1hRx/1GOrh8Q9otouJrzDvoJ4PfW8NkL78x/sP9uZ29cnz/zZn703OnZJSVxR30N
	 ZEgE+Ub7wOsjZo7vW2UmATJEMGmTgXqfTemWbkTNjA8a9htoQhpmhd52WcgBOKxofgo6y
	 9I41WwtZm6+xuRAka6bHytlzj1YblXeAAjFDVbRQNyAqYFqGEURiIl+GxyYElRKScw6iI
	 QI3NXEqE4ZXFKwayUSDmnNxRF2RPha58vnBrZBP4Q0qsPHgs5Nlw1PVC+ykfxr+7/sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ETCS/hLxMV7sMTaaXEoluvk6h8eHiyGYC4tNMu5imr0=;
	b=HX00AvhiJcIGn6188oVo9pKtwPgjrQNysbknFAEkL/viV0O4P4xuja4oGYf/5SYQBueo
	 ytucfoclgwl4s91bfzo3LK6ZFLZoQ8TevTJaDeTHOw/C6uTx3On1IyeEyUex49jxdrKI+
	 rO0ASrU3OFEap9lG9HQmypQg21n/4JzAliGxqEVHv6AxiF6VgMNhX+u0vFuYad1E/ulSA
	 t93Qf5eSseGUvkQX/4fwwfObCKQjADKHJkJIoTek0kMNBx9SYT1H2dyNmEOP2VnXNWm1s
	 80dmDaIA47d6AYeGzVzeW27BwJldOEaZImGbLg2lFuWbAeXGbt6SGAsoeLDerdbYrmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2ZTLCtb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2644606A31A
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2ZTLCtb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 522F91F000D9;
	Sat, 26 Dec 2026 00:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245673;
	bh=ETCS/hLxMV7sMTaaXEoluvk6h8eHiyGYC4tNMu5imr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b2ZTLCtbGdFyVVz5A9wNCEnF1fvyeZPQV4OFW3Rm8wa478aR2DyN26RYjegFkFfFW
	 hE0U42cAQo/tokXu9gHJpRAbQbJfU56TS8O22i5G3uvNZJXbKtGiVEJpKKFX65lKJa
	 leQ5rh2kor4XQczpiy1Fe/mAf/CM+9rAxwNUb/GA9KHhsslCpxYYst5aXwyIRovaxE
	 5bYbxcRnieC0WlsC2MlmOLQIehsO6K+T67VYsF4PDoAhNxri2+5XT94wkSaaKatQQv
	 4PHtERn+kHDxp9U9ISzIEQWkQWJmnG6AbW33w76+XfEj60BvWUaYkOhP0zReEgQaVJ
	 3Nw37iKMUTh3Q==
Message-ID: <sashiko-outbox-288562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/7] crypto: amcc - fix the DMA mappings of the
 source and destination
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "James Hsiao" <jhsiao@amcc.com>, "Christian
 Lamparter" <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261226002723.794376-6-rosenp@gmail.com>
References: <20261226002723.794376-1-rosenp@gmail.com>
 <20261226002723.794376-6-rosenp@gmail.com>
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
Date: Sat, 26 Dec 2026 00:41:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: amcc: premature DMA map and dcache sync before ring
  checks
- [Low] crypto: amcc: dst map error path in crypto4xx_build_pd() omits
  SKIP_CPU_SYNC
--

commit f06970f6d803359773c0c15cdbb3e8a0e1d2a9b6
Author: Rosen Penev <rosenp@gmail.com>

crypto: amcc - fix the DMA mappings of the source and destination

This commit converts crypto4xx_build_pd() to map the source with dma_map_sg=
()
and the destination with DMA_FROM_DEVICE before reserving ring descriptors,
storing the mappings in pd_uinfo so completions and error paths unmap what
was mapped.

> diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/c=
rypto4xx_core.c
> index 31f544f806cf4..e70a44252fdef 100644
> --- a/drivers/crypto/amcc/crypto4xx_core.c
> +++ b/drivers/crypto/amcc/crypto4xx_core.c

[ ... ]

> @@ -702,6 +723,27 @@ int crypto4xx_build_pd(struct crypto_async_request *=
req,
>  		}
>  	}
> =20
> +	/*
> +	 * Map the buffers before reserving any descriptors, so a mapping
> +	 * failure has nothing to give back to the rings.
> +	 */
> +	nmapped =3D dma_map_sg(dev->core_dev->device, src, src_nents,
> +			     DMA_TO_DEVICE);
> +	if (!nmapped)
> +		return -ENOMEM;
> +	num_gd =3D nmapped =3D=3D 1 ? 0 : nmapped;
> +
> +	if (!num_sd) {
> +		dst_len =3D min(datalen, dst->length);
> +		dst_dma =3D dma_map_page(dev->core_dev->device, sg_page(dst),
> +				       dst->offset, dst_len, DMA_FROM_DEVICE);
> +		if (dma_mapping_error(dev->core_dev->device, dst_dma)) {
> +			dma_unmap_sg(dev->core_dev->device, src, src_nents,
> +				     DMA_TO_DEVICE);
> +			return -ENOMEM;
> +		}
> +	}

[Severity: Low]
Should this error path call crypto4xx_unmap(dev, src, src_nents, 0, 0,
DMA_ATTR_SKIP_CPU_SYNC) instead of dma_unmap_sg()?

Without DMA_ATTR_SKIP_CPU_SYNC, non-coherent 4xx DMA ops clean the source
from the dcache a second time even though the engine never saw it.  This al=
so
duplicates crypto4xx_unmap() and contradicts the commit message's statement
that the source is always unmapped with DMA_ATTR_SKIP_CPU_SYNC.

[ ... ]

> @@ -729,25 +771,23 @@ int crypto4xx_build_pd(struct crypto_async_request =
*req,
>  			((PPC4XX_NUM_PD * 15) / 16);
> =20
>  		if (is_busy) {
> -			spin_unlock_irqrestore(&dev->core_dev->lock, flags);
> -			return -EBUSY;
> +			rc =3D -EBUSY;
> +			goto err_unlock;
>  		}
>  	}
> =20
> +	rc =3D -EAGAIN;
>  	if (num_gd) {
>  		fst_gd =3D crypto4xx_get_n_gd(dev, num_gd);
> -		if (fst_gd =3D=3D ERING_WAS_FULL) {
> -			spin_unlock_irqrestore(&dev->core_dev->lock, flags);
> -			return -EAGAIN;
> -		}
> +		if (fst_gd =3D=3D ERING_WAS_FULL)
> +			goto err_unlock;
>  	}

[Severity: Medium]
Does mapping src and dst before checking ring availability add full-buffer
dcache maintenance to every -EBUSY and -EAGAIN rejection?

On non-coherent PPC4xx, dma_map_sg() cleans src and dma_map_page()
invalidates or flushes dst before dev->core_dev->lock is acquired.
Previously these rejections returned before any DMA mapping.

Passing DMA_ATTR_SKIP_CPU_SYNC in err_unlock avoids a second sync on unmap,
but cannot undo the map-time cache maintenance.  Under ring saturation, each
rejected or retried request burns cache-maintenance cycles and evicts
in-place buffers from L1 dcache, degrading throughput.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226002723.7943=
76-1-rosenp@gmail.com?part=3D5
