Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793932;
	b=5oEenssxKUD/xvcStgTMNajGrkrJiSAdpFOeZIV6cCD1Ovqm7ThobCfSDh1F/9zXTll7
	 7fv82tmrTxHy3JSRAIMxnpZZidfRvJuX7F1SgnX2eq/ZTkFEBBRXAWv10/l9wM/J1Vhcd
	 tgqqTdPVAPzi2KbO6uDgNPppAdt2wlGK1uVcb5GmrbGIFZH1eFmR3B8MRpZaJVkowVcU4
	 ToiDqLo9i/FzSfBDXw1Cyw8y6xzPJFB3ty9kRjXQor13D4MbofU3e8GD22m5O0aUL1cOM
	 wwEsyAU4aXP0DU16MWY3c6mktyQ30LqJfjgJ1a1/1ssjn5hvmtZv3yh1pXObdq/QNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ggGIq/x3TPlj90LLHsI1ZG5+Bhyk+byU/+wV39wcEt4=;
	b=MLUVOtVQigrLRKAAqIR+PfSv9BFLUzSs94ojC7fH6AoVwiyMKwr9QkCO8xsqxIr3iE+n
	 mCmdC+3rpMaW050n264P0HXh5xLoeuRUKendLleQHRLUWhCddL/Yq2TNTzQP58uHxrpIS
	 S1wDgRcSibjM1AYTe7V1ZjYKGZkvP0ntuVV2K2bUUqLi6vAUdmcukTWp1mOxDkhncg+qn
	 3IZ21czlytDjNTOl3YWLuES8vuGrokOPowwajqt3SN/FLu/FySkcF2/L4mNFMWBvBrimc
	 xoPL6hQEi34kjFmburqrkCm4Cl6xbufOlRD9xbE+JnHPJm+B1hQsdG9yqvasm1AdQbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNPzwhHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72A5606A31A;
	Sun, 20 Dec 2026 19:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNPzwhHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880131F000D9;
	Sun, 20 Dec 2026 19:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793932;
	bh=ggGIq/x3TPlj90LLHsI1ZG5+Bhyk+byU/+wV39wcEt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GNPzwhHYFhIa/lkrUqQDAsU9nkKOx3SsNGKw5oboS/PjCL6bryCqVszwZGiUnxBYk
	 ydSu7mfdfRQZ7nqk8pTsi2wilELvgvOZfbzdA5y481dE9nizZsq94AADCFXI/KVwDa
	 FI0iOuKVRptFXKKULB/obCMlovCMqyxuOspTK4rGeJSFMMPEPnma2thQG3/TM1/boM
	 8N+ZQMlbqpuAKRlQVZAjGNRI8rgwgBnaIBFtb3ttWi44a7YklLhp9o6/f3iE5rcaa1
	 vrOJ7JEk2PpPlW3zmf8PtyfaYO/Lr60eB3U5Sy/02p5pHpXA13OuUg2yMxBY1Szmgr
	 6YXxSWNVztcJA==
Message-ID: <sashiko-outbox-280635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] crypto: mxs-dcp - Do not map the bounce buffers
 for each transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, "Marek Vasut" <marex@denx.de>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220190011.313877-5-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-5-tomaspaukrt@email.cz>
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
Date: Sun, 20 Dec 2026 19:12:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: mxs-dcp: unbuffered coherent bounce buffer writes
  stall ARCH_MXS
--

commit 820f76bade233b34c1692d8ea215bf194a91d1b4
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Do not map the bounce buffers for each transfer

This commit allocates the DCP descriptors, payloads, and input bounce
buffers once as coherent DMA memory, and allocates the AES output buffer
once as non-coherent DMA memory synced per transfer, removing per-transfer
dma_map_single() and dma_unmap_single() calls.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index bbef3dc53ad03..67b4ba6c49721 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -1112,13 +1072,21 @@ static int mxs_dcp_probe(struct platform_device *=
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

[Severity: Medium]
Does allocating aes_in_buf and sha_in_buf in sdcp->coh with
dmam_alloc_coherent() regress performance on ARMv5 ARCH_MXS platforms
(i.MX23 and i.MX28)?

Unlike ARMv7 (i.MX6ULL), where CONFIG_ARM_DMA_MEM_BUFFERABLE enables
write-combining coherent mappings, ARCH_MXS uses CPU_ARM926T with
CONFIG_ARM_DMA_MEM_BUFFERABLE disabled, so pgprot_dmacoherent() maps
sdcp->coh as L_PTE_MT_UNCACHED (uncached and unbuffered).

Every store in the bulk input copies in mxs_dcp_aes_block_crypt() and
dcp_sha_req_to_buf() then bypasses both the D-cache and write buffer,
stalling the CPU pipeline on each SDRAM write.

On all platforms, CBC decryption in mxs_dcp_aes_block_crypt() also reads
the last ciphertext block for IV chaining back from uncached in_buf, and
mxs_dcp_run_aes() reads sdcp->coh->aes_key[0] from uncached memory.

Allocating the input bounce buffers as non-coherent DMA memory (at least
when CONFIG_ARM_DMA_MEM_BUFFERABLE is disabled) and syncing only the used
length with dma_sync_single_for_device() would avoid full-4 KB cache
cleans without regressing ARCH_MXS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220190011.3138=
77-1-tomaspaukrt@email.cz?part=3D4
