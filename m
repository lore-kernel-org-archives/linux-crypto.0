Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155202;
	b=LpXdrc9VbLfta8VhaH6+JYYNeo3D4G+F8FuTaU7mwLnBvkSDqQsp2FHhdaSx+nbeRhKP
	 UiJuU5tSOZBRW5LmS+wEYSoRjIT12j1ubG8f23JyXZnCejwmO7W5VUS/gBwsPAcRrf54h
	 hEjweJEVRdCvQwyNDhoarH+p1sRiuecQXVxIwLhpdPfiLx6q5Lb/ezAFkIqI+vk5ZFj83
	 P4JZTHNXzzhBzJUoaCZiELznBllUOq30lZugOiHD2395A+nUuoeZmd2LbWGEMG0TVOfvc
	 odh49yvwZurMtmExF92ES+kBzjcFaTx+oK6IQBBgbeJtwIsbLxHFPp/PH32VS62XvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jiepD3zlKpFePafSbh97JrSMy3bOMXPDVjmc59Asb+8=;
	b=zElEsX2hlMkY8Ndm/4BJslfcOzywm3bLNMKNxOUyk6/1yX+sQVc+g45x8PVoR2zO/1cz
	 PcnJoyZkVXD5BcEHXDGzxkqCp2iOUTkRONpM/gErnHO4a2JNQsjuxQintxFlqZhdwwBxh
	 t6/n3J+3DEd9JPSJRuMMtKhgE6LoJMrRFfdCBcs7b4VNYpPxDoc8cinBXbURD03Dp1CzC
	 TIcC++CAbJerIFxlLnZkR4pJrlNc/LM3s55cpXW0nLFv0UIX1syqtoCk6flbqokqDk+Ub
	 7yK+X9BYk/S5dLuZBSiQSrdEf5Bb5mdn/uSTQzt46srkiTXD+HeyCnK8dPJ5GyZatbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxtuTs1Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090FA606A327
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxtuTs1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13DE1F00936;
	Sun, 13 Dec 2026 09:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155201;
	bh=jiepD3zlKpFePafSbh97JrSMy3bOMXPDVjmc59Asb+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hxtuTs1QKAEJdPFkEe6Iz7+9Yr4LlH0/p49/zfqS4kyJFw6AFbuGeK3JZvmBpDZCC
	 dtAD8E+ohdM+p7QM1cAxgZdghdpnjsQE98VIak4/KU17NLsxit+pRKuenqyF/Zl/vU
	 mDI54D2EQpwSryep4zxzdWINRdT3Yt9iLQiiR3uEqMajPLTtKk1fvxHRonvUyfs1EP
	 Re3xzgjBDT7MbIRmc9toOpmjlABytXHHgPMP0XlKBD7nQDp3C9fcF+StMeVuwdIs+Z
	 B073o9VTmsdZdzRVE5MumoDoThMcs+cpazAXAPJ/3ua7t/WMxpkoioYvw0Yias0li6
	 krNQHt7Ncyibg==
Message-ID: <sashiko-outbox-266582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] crypto: amcc - fix the DMA mappings of the
 source and destination
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "James Hsiao" <jhsiao@amcc.com>, "Christian
 Lamparter" <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261213093400.3369899-6-rosenp@gmail.com>
References: <20261213093400.3369899-1-rosenp@gmail.com>
 <20261213093400.3369899-6-rosenp@gmail.com>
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
Date: Sun, 13 Dec 2026 09:46:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: amcc: premature DMA map and cache sync before ring
  checks
- [Medium] crypto: amcc: redundant dcache clean on DMA_TO_DEVICE unmap
--

commit c18c2e81053d3bcae84772afc9de2fb7f4a32a15
Author: Rosen Penev <rosenp@gmail.com>

crypto: amcc - fix the DMA mappings of the source and destination

This commit maps the source scatterlist with dma_map_sg() and the
destination page with DMA_FROM_DEVICE before reserving ring descriptors in
crypto4xx_build_pd(), and records the mappings in pd_uinfo so completion
and error paths unmap them.

> diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/c=
rypto4xx_core.c
> index 31f544f806cf4..fae400ca27d24 100644
> --- a/drivers/crypto/amcc/crypto4xx_core.c
> +++ b/drivers/crypto/amcc/crypto4xx_core.c
> @@ -477,6 +477,25 @@ static void crypto4xx_copy_pkt_to_dst(struct crypto4=
xx_device *dev,
>  	}
>  }
> =20
> +static void crypto4xx_unmap(struct crypto4xx_device *dev,
> +			    struct scatterlist *src, int src_nents,
> +			    dma_addr_t dst_dma, u32 dst_len,
> +			    unsigned long attrs)
> +{
> +	if (dst_len)
> +		dma_unmap_page_attrs(dev->core_dev->device, dst_dma, dst_len,
> +				     DMA_FROM_DEVICE, attrs);
> +	dma_unmap_sg_attrs(dev->core_dev->device, src, src_nents,
> +			   DMA_TO_DEVICE, attrs);
> +}
> +
> +static void crypto4xx_unmap_pd(struct crypto4xx_device *dev,
> +			       struct pd_uinfo *pd_uinfo)
> +{
> +	crypto4xx_unmap(dev, pd_uinfo->src_va, pd_uinfo->src_nents,
> +			pd_uinfo->dst_dma, pd_uinfo->dst_len, 0);
> +}

[Severity: Medium]
Does unmapping src with attrs =3D 0 trigger a redundant dcache clean on eve=
ry
completed request?

On non-coherent PPC4xx, arch_sync_dma_for_cpu() does not skip DMA_TO_DEVICE
and calls __dma_sync_page() -> clean_dcache_range() across every source
segment in softirq, even though the hardware only read src.

Passing DMA_ATTR_SKIP_CPU_SYNC on the DMA_TO_DEVICE dma_unmap_sg_attrs()
call avoids the extra cache sweep while still unmapping the scatterlist.

[ ... ]

> @@ -702,6 +718,27 @@ int crypto4xx_build_pd(struct crypto_async_request *=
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

[Severity: Medium]
Can mapping src and dst before the ring checks hurt throughput when the
rings are saturated?

On non-coherent PPC4xx, dma_map_sg() cleans the dcache for src and
dma_map_page() invalidates or flushes it for dst before taking
dev->core_dev->lock.  Unmapping with DMA_ATTR_SKIP_CPU_SYNC at err_unlock
on -EBUSY or -EAGAIN does not undo that cache maintenance.

Under ring saturation, every rejected request pays full-buffer cache
maintenance, evicting in-place buffers from L1 dcache and burning CPU
cycles that compete with crypto4xx_bh_tasklet_cb().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213093400.3369=
899-1-rosenp@gmail.com?part=3D5
