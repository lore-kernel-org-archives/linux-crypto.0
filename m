Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030233;
	b=aqkWtn1cu7tm59eDhn13hWUDT7FAaVp5yUitooO4l6X4QKxyeXsq2uH7w4Qy41TfR9U7
	 VuU4o7MAqe7riD1vMukR1kDOHCK+qCrvuZZqe2pXK1V28ZENIzMTCdB/jkxcbHNK/0X/h
	 ySWfoTpM8B/ZeNtVWgcYV8xd/vwgRAv2xM4vfkuJMSjP8qCsaKAaulaq6eHb0xIS+g/ae
	 W3gmieeh8s262zuSERJE7wU3ZFgkRaBQaFqErLgkpFOO6RGyxjoaetDYR9dZ5ekmI+3Sa
	 aVYzjg+iRoepH61UxqdNwsMO3zd2Smwp64rYrGxe3XNQK06tWF64epG/vZ++Wr55LRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7/iCpA1mBXVPCLq88feF9XavOlR8vnk/IeCcwuDn15o=;
	b=lNqzubLedxJLOluDqGxjgoSSFN5ApCB1ax+P1uXoJVFTHWkdiLeJh1BsaVj1T71i0sNE
	 MpNMlP/PmfVFpk/Bm4WZJm0AImPHWgl7LLgoWZ7hTuPFR+AhY1JgCe1GeWN0cHa3yNics
	 Z7Tgp2hzk6hSx/+adRcJvcqWtJJel6dW5YVHxjktPrFGQgUOg/0Uvu/ishqJGboy0Yl9W
	 LBSatKksaWQ5fEyE9FZWovR46QEPpWsofjZJZ7ECP2y48OrsVqItdO4NSVquX1kTd4s7Y
	 kgSijKi+Ub6ZpAdFo/d56DZir/jOtHzF0izKfAtg9vxQailBKfF/VL0Ee2exSLJPkMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2b3lNzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC958606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 23:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2b3lNzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5458E1F01562;
	Fri, 11 Dec 2026 23:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030232;
	bh=7/iCpA1mBXVPCLq88feF9XavOlR8vnk/IeCcwuDn15o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q2b3lNzPwDS09v8jUj4t1O0FnXCLJh74yo305LTuSZDk6rIXkA0L8J/csRjGMyrwL
	 olIJj+dUZC7NJrbcRTK+r8orVQVJnql8N7aeY0izm8ZQvjh/x4NZnSnFR8JGXNme5b
	 INdmT4MczErAnGgWBHb+xibL0XxFaSR2TM/psCB0kr4vc/rRI9HMqYKBxu8jFXjRbC
	 BjHSYw4gLcKVpE9oPTg3Z/PdMJgGWZH+vqM3oBceYyNhcUKRXpTlA2sqdi8sU4xeWZ
	 hpnPiUUnNcB0Fk+asfW9fCtb4a8WaIM+ryVPxMYarb0qq3IaG1HPJr09wOBJ6raS7k
	 UmWf1/BT+4VKw==
Message-ID: <sashiko-outbox-264717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] crypto: amcc - fix the DMA mappings of the
 source and destination
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "James Hsiao" <jhsiao@amcc.com>, "Christian
 Lamparter" <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261211224859.570943-6-rosenp@gmail.com>
References: <20261211224859.570943-1-rosenp@gmail.com>
 <20261211224859.570943-6-rosenp@gmail.com>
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
Date: Fri, 11 Dec 2026 23:03:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: amcc: redundant DMA map and sync on busy/full
  crypto4xx_build_pd()
--

commit abfb238ef68da323fcf3291ad63ae70d9a8eb225
Author: Rosen Penev <rosenp@gmail.com>

crypto: amcc - fix the DMA mappings of the source and destination

This commit switches crypto4xx_build_pd() to map the source with
dma_map_sg() and the destination with DMA_FROM_DEVICE before reserving
ring descriptors, recording the mappings in pd_uinfo so the completion
and error paths unmap what was mapped.

> diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/c=
rypto4xx_core.c
> index cb4ba971957a3..c56298ad3a8fa 100644
> --- a/drivers/crypto/amcc/crypto4xx_core.c
> +++ b/drivers/crypto/amcc/crypto4xx_core.c

[ ... ]

> @@ -702,6 +716,27 @@ int crypto4xx_build_pd(struct crypto_async_request *=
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
> +
>  	/*
>  	 * The follow section of code needs to be protected
>  	 * The gather ring and scatter ring needs to be consecutive

[Severity: Medium]
Does mapping src and dst before checking ring availability introduce a
performance regression under saturation?

Previously, crypto4xx_build_pd() rejected busy or ring-full requests
before doing any DMA mapping.  Now every -EBUSY or -EAGAIN rejection
maps both buffers and then unmaps them via crypto4xx_unmap() without
DMA_ATTR_SKIP_CPU_SYNC.

On non-coherent PPC44x (CONFIG_NOT_COHERENT_CACHE), both map and unmap
run __dma_sync(), causing four full-buffer dcache sweeps for each
rejected request.  Under overload on single-core PPC4xx SoCs, this
competes with crypto4xx_bh_tasklet_cb() and worsens drop storms.

Checking ring capacity before mapping, or at least passing
DMA_ATTR_SKIP_CPU_SYNC on the err_unlock unmap path, would avoid this
overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224859.5709=
43-1-rosenp@gmail.com?part=3D5
