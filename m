Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412889;
	b=d5gzy5xjevyfNzUW987nHfL/sKMj9VLwfmu25V+orIMEocYORnZCGbnqehV9AEDc00GV
	 1vpsl16VI8as/aDUsukDktRseGiytxWjphpc6gYvWi7XThUg0iaNVnDUzVFXANaplJ1LL
	 /nZDs7JhuJaskP5ZXlfKbZBGGoRKT1ZN0B7VCYCgWmpOAsIrhmJqFgJ8ev5r2jplK+qy/
	 NSaM2WkzZkREJUIzLJct66roRy4fRhsdw7FprH7jajbddt76JQGrSngJet86LwdUtWKah
	 SEUm1tmRn3ga4TlWs1nnsYB8G4RzO+9CdOfHbpPMpP19BEpbxy1+8rJqp9HWlY8xByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q2yRzPLnEYR8MPM2y+29pYcf0k5JtMHNffBmDG4sJkY=;
	b=LdLpRttIdkQkBFTvp6jhxltTLA4OMfoihR5ZIxNesFAt2MNUD45yvAvxrbanZXVzqHfo
	 j8ERVfcmdbjJYpVzM9GNzkeqDgnIobcsp5grL6nYNs/FOXgu0jVKuACUviDzvKkpDnFEF
	 8LiDE9SqCSM1Rse7OcSY1RkKZc8ehjx+zyips3ggBA6x8zdctfDzVvy0kd3emmFmmkkt/
	 ztJHC6h/AbH28naO4CbDVfp7AapuRJKynVs0Iz8ihJfH+yzLRbyJrLv/wwXVDRfW1NzNl
	 Z3TrM94A14p3gs9905E5FPrn8+VBiy0pGdLcgwOB56ldtU1EWF1wrgdlckz+SkbJWAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bicqH1Xv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26F9606A333
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 23:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bicqH1Xv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F5AE1F000DA;
	Sun, 27 Dec 2026 23:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412889;
	bh=q2yRzPLnEYR8MPM2y+29pYcf0k5JtMHNffBmDG4sJkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bicqH1XvK8LaBWOP5RE0Fq15vtjUHghvMlRwEJdqB1K6NKAN0Za3Jb9jyySDu7TIZ
	 JjlMRleQuit8wL7vPwdnxxxl9OQBfwJALWSwoxwgrZADHkRHFmEfPWpKpzAXrMLAX1
	 lcboxzgyBUF4Wo/fmHVuPbEVjeWrtIHubPsKEr90WufoSmuRxGujSYyg0k5mtt3vkb
	 e4nEJhtNuI5SRnHgsjQUvN3WOeRgwH3sLuFFyVXcHmSG0GXXiJeQjvEeapxntAQdgQ
	 U2OKiUKqSV34rKaLB/CeROqeMwbwNPnBua1uyn5IV3Edzm0uJBOekz4GMnVIMt7kwg
	 3+pyWiEMVmpYQ==
Message-ID: <sashiko-outbox-289854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/7] crypto: amcc - fix the DMA mappings of the
 source and destination
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "James Hsiao" <jhsiao@amcc.com>, "Christian
 Lamparter" <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261227225412.63191-6-rosenp@gmail.com>
References: <20261227225412.63191-1-rosenp@gmail.com>
 <20261227225412.63191-6-rosenp@gmail.com>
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
Date: Sun, 27 Dec 2026 23:08:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: amcc: unset max_segment_size triggers DMA debug warn in
  dma_map_sg()
--

commit 7244f6fd6d8e7ea2448f30b01db8f993352e90f5
Author: Rosen Penev <rosenp@gmail.com>

crypto: amcc - fix the DMA mappings of the source and destination

This commit switches source buffer mapping in crypto4xx_build_pd() from
dma_map_page() to dma_map_sg(), maps the destination with DMA_FROM_DEVICE,
checks mapping errors before reserving ring descriptors, and unmaps both
buffers on completion or error.

> diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/c=
rypto4xx_core.c
> index 31f544f806cf4..33fedb4dd5b3f 100644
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

[Severity: Low]
Can this dma_map_sg() call trigger CONFIG_DMA_API_DEBUG warnings for
source segments larger than 64 KiB?

Under CONFIG_DMA_API_DEBUG, debug_dma_map_sg() -> check_sg_segment() warns
when sg->length exceeds dma_get_max_seg_size(dev).  Since crypto4xx_probe()
never calls dma_set_max_seg_size(), the limit defaults to SZ_64K, so any
source SG entry over 64 KiB will now emit a DMA API debug warning.

Calling dma_set_max_seg_size() in crypto4xx_probe() with the device's
supported segment limit would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227225412.6319=
1-1-rosenp@gmail.com?part=3D5
