Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204347;
	b=ouGyExVLvNV9JQ54EeC5APEEEp4W07wW7TXmO1tp+FixuobKrUH92wf7cO1n4f3w3RkN
	 VvnpmxP6pDWqM3u8bKXL3u4bXhiL1oQpu3jtAtrVF/yTK9d73P+zRKsQvD96lQ7IP+w+d
	 EcSmLfAEgCl6TKHHtryI0UgCfBLxEYF32FI3+lQiWbkAIgp8rGrRIgYtuy5PlG7fo18+g
	 2TJE1aIbOsQFwoMny2+aAVDqvwpEYNKijv1JPTTGyEyAe983LVktgqgSPKJfH+ij/uBim
	 R/gzdksTh/JRtBuWnZ/cTCcyuDX4G0N9Bv7dMMESrC8s92RDBFRyAt5R+pvFnIaJgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tQYalZsbQymRsv0DpBHeCPkepdVtbJK4uMdYV+MXsnw=;
	b=lHRh9jx+SqOPt9wVPKyp3hcyfoXdzFWfcSMP/efVz1ggpcMG/IAP8HDQPe2sv+XiLeZU
	 wuH1a+XhXYI+kXabBRGD0a7L3eGDO9RVi63gPEJUPdGFVsfsORsG24Kqvr6sTAj6CExPn
	 afTg9kwu828HHVWOMupW/kupcZxP5shzqh8RlNP7gfm43Ed5WsWNWPw1VoAOmE9NGXkn8
	 7d4HubiQntUZIC49eda4BYlGwrf2zI7j6PZh9f1dXTvb2iT3ozikrTza+g3R0kax7FfPY
	 F1SzZCE9DvBeV7OyTfXprdKMko986EtIrUISfwGg+sD7mi+8eTz9fZ8o+DNoq0C+r9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe6lgogc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFBA606A31D;
	Sun, 13 Dec 2026 23:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe6lgogc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 450371F01562;
	Sun, 13 Dec 2026 23:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204346;
	bh=tQYalZsbQymRsv0DpBHeCPkepdVtbJK4uMdYV+MXsnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qe6lgogcFP928ZspKjbK75anC6pGp2njFSW+mzJAEJJUKnCBqGarHu2joMfP2Ehcz
	 a+UC+iOrG+IgWWehtyV2h66KnUyhl4jCQCdA0IYoaaSqLhFvIxpaBOj8YpkwAffTT/
	 RRcMZV7x3/za75ZYtZBBhaHHTZaq8+n0B1N0DmqwQrzdPptoovG10m7W+42laWx1+F
	 6P4QR8D7nMV+9qWG5FD3O6w+mluKZcHHoZ2JzcdOzCZRgkQX//SzPckhnN0iicGYY9
	 PxrEWBb1dOFln1575/kqmnKEqvzBSoEBh6aa8slzv0XZ7g6I6wotuWqm4I3sQ1rr+k
	 KeWKROzPMVjRg==
Message-ID: <sashiko-outbox-267443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] crypto: mxs-dcp - Do not map the bounce buffers for
 each transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261213231310.397182-4-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
 <20261213231310.397182-4-tomaspaukrt@email.cz>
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
Date: Sun, 13 Dec 2026 23:25:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: mxs-dcp: unbuffered coherent bounce buffer writes
  stall ARCH_MXS
--

commit fd8a176a60a6efe3850eecf35b5bf8cdf84695af
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Do not map the bounce buffers for each transfer

This commit allocates the DCP descriptors, payloads, and input bounce
buffers as coherent DMA memory once at probe time, and allocates the AES
output bounce buffer as non-coherent DMA memory synchronized per transfer.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 0034be2be3596..25d3e5c1862de 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -1107,13 +1067,21 @@ static int mxs_dcp_probe(struct platform_device *=
pdev)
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

[Severity: Medium]
Does placing aes_in_buf and sha_in_buf in coherent memory regress bulk AES
and SHA throughput on ARCH_MXS?

On i.MX23 and i.MX28 (ARMv5 CPU_ARM926T), CONFIG_ARM_DMA_MEM_BUFFERABLE is
disabled, so pgprot_dmacoherent() maps coherent DMA memory with
L_PTE_MT_UNCACHED (uncached and unbuffered).

Every store into the 4 KB input bounce buffers in mxs_dcp_aes_block_crypt()
and dcp_sha_req_to_buf() then bypasses both the cache and write buffer,
stalling the CPU pipeline on each write.  CBC decryption in
mxs_dcp_aes_block_crypt() also reads the next IV from uncached aes_in_buf.

Allocating the input bounce buffers with dma_alloc_noncoherent() for
DMA_TO_DEVICE and syncing actx->fill bytes with
dma_sync_single_for_device(), matching aes_out_buf, would avoid both
full-buffer cache cleans and unbuffered writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213231310.3971=
82-1-tomaspaukrt@email.cz?part=3D3
