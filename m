Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203855;
	b=oHm3/EeG5wrIe59RKsYIw0Bhk4L5TYM1jjiKxfy7NU2YuPEA0NeNNqzGyoYOiuOXa0uE
	 cqUuYSFXmJX4FbSBL+b5NO3fpeVexXPL/7rtHGpZ7alkcdeFJn0EVTBkcrq3PnlmveIIQ
	 sB3IlUnV46hT0hTV2EihLg7XpC2d9VylEIMRfjo5RvqCiPB4NLdspr484L7p0FAYPbW60
	 dyV0TUupsbEtv2K7oG4IB/16rbp7IrR3M12Gpfr62ai2uv849HaQpJS9/bHGGNDRtaIaQ
	 OeGVNLL8P/sMzjHJUYwUit5nzgxjqtOLiD3W5oB8yHWB+TL3b1hQnZGrCGDJ0mX94wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=15XRYpwZognsr3QIeEaHoOp7SXEOtS4ySWjbSiDbpQ4=;
	b=3DtKjD8OkRTa/dgibeT//guZ0PZaLDiszjPa36PLip+XUuWAS3znMIi1pS4k8Ce65dpp
	 8ocjkYYrfcttNDu7ZCY5XYPvd5AdMQEsnOWXo7cBASsBmocVt4VLEzGOtpTnHOFWTYGZ8
	 ZWN3A9HAXVSCBwjqFxArnCVwoyLf1eEVOjOhfdDRqtaph0BOKfSpgAOXfybLr31/UULMi
	 fJcoVuKJwTK9P8zBwNeFvuM9stCaw3gf/ZUZ8fgqDFy/7KB/JaDpJzUImadnN/MNk/0QI
	 s9+GwZJ+HD0P8AsIintoV4vM8K9Mpk5WZmVd2MYmQXYcHmfbGhPoVqofD8JO/gwRN9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnkW67Pv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8251E606A31A;
	Fri, 25 Dec 2026 13:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnkW67Pv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A86401F000D9;
	Fri, 25 Dec 2026 13:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798203855;
	bh=15XRYpwZognsr3QIeEaHoOp7SXEOtS4ySWjbSiDbpQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WnkW67PvYcrgYC0mdWOAoaEZusDY+zPG0BjeBXPKuOMoLVi9O3Zmmo3mjB5lYEURs
	 t53CaYqtpH09REPxwhFtgqst5+E4pSsSgwibsU/pX1mxJKv2g/7JrOgqWYOQxAU2lq
	 sk/P2Pr/y7Ap9JRc2+kS5C5UEe3ZLBrgCd+DbmR6BIukVMnyuP22DV/PdWuhho19vf
	 VQsV2qoA9lcyY6sqb51bpYtjGD/FTyExh6WP7Catrb/G/SokwAaBeLTLka0nvZHqn1
	 hl8gim8WY4EKIgZk5Qze9xcVQC6qw8l+y4cV6AhQNyCG1WJ76hhKn2MXWyXhs4C87y
	 PKaZCmzsIWbNw==
Message-ID: <sashiko-outbox-288260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] crypto: mxs-dcp - Do not map the bounce buffers
 for each transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Frank Li" <Frank.Li@nxp.com>, "Sascha
 Hauer" <s.hauer@pengutronix.de>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Fabio
 Estevam" <festevam@gmail.com>, "Radu Solea" <radu.solea@nxp.com>, "Franck
 LENORMAND" <franck.lenormand@nxp.com>, "Leonard Crestez" <cdleonard@gmail.com>, "Marek
 Vasut" <marex@denx.de>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225124926.3025114-5-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
 <20261225124926.3025114-5-tomaspaukrt@email.cz>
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
Date: Fri, 25 Dec 2026 13:04:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: mxs-dcp: coherent aes_in_buf causes unbuffered stalls
  on ARCH_MXS
--

commit 9beaa88443a55dee99664746bc6447225a7fb932
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Do not map the bounce buffers for each transfer

This commit allocates the DCP descriptors, key buffer, and AES input bounce
buffer as coherent DMA memory, and allocates the AES output bounce buffer
once as non-coherent DMA memory synchronized per transfer.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 18587da454e1c..0e9eb81ac8a3d 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -708,13 +692,21 @@ static int mxs_dcp_probe(struct platform_device *pd=
ev)
>  		return ret;
> =20
>  	/* Allocate coherent helper block. */
> -	sdcp->coh =3D devm_kzalloc(dev, sizeof(*sdcp->coh) + DCP_ALIGNMENT,
> -				   GFP_KERNEL);
> +	sdcp->coh =3D dmam_alloc_coherent(dev, sizeof(*sdcp->coh),
> +					&sdcp->coh_phys, GFP_KERNEL);
>  	if (!sdcp->coh)
>  		return -ENOMEM;
> =20
> -	/* Re-align the structure so it fits the DCP constraints. */
> -	sdcp->coh =3D PTR_ALIGN(sdcp->coh, DCP_ALIGNMENT);
> +	/* The output buffer is synchronized for each transfer. */
> +	sdcp->aes_out_buf =3D dma_alloc_noncoherent(dev, DCP_BUF_SZ,
> +						  &sdcp->aes_out_phys,
> +						  DMA_FROM_DEVICE, GFP_KERNEL);
> +	if (!sdcp->aes_out_buf)
> +		return -ENOMEM;

[Severity: Medium]
Does allocating aes_in_buf as coherent DMA memory regress performance on
ARCH_MXS?

On ARMv5 ARCH_MXS (i.MX23 and i.MX28, CPU_ARM926T),
CONFIG_ARM_DMA_MEM_BUFFERABLE is unconditionally disabled, so
pgprot_dmacoherent() maps coherent memory as L_PTE_MT_UNCACHED
(non-cacheable and non-bufferable).

Every store in memcpy(in_buf + actx->fill, src_buf, clen) in
mxs_dcp_aes_block_crypt() then bypasses both the D-cache and write buffer,
stalling the CPU on each SDRAM write, whereas streaming DMA_TO_DEVICE on
ARM926EJ-S cleans dirty cache lines in bursts via arm926_dma_clean_range().

On all platforms, CBC decryption in mxs_dcp_aes_block_crypt() also reads the
last 16-byte ciphertext block for IV chaining back from uncached coherent
in_buf.

Allocating aes_in_buf as non-coherent DMA memory and calling
dma_sync_single_for_device() for actx->fill bytes would avoid full-page
cache cleans without regressing ARCH_MXS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225124926.3025=
114-1-tomaspaukrt@email.cz?part=3D4
