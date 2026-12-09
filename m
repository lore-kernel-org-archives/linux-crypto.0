Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844888;
	b=fXgxL+BKhPtTvpSY2KIAn9PmMYi3BZEkOcc4+Uz963hg+l+vslza1OMkl31YloGwOrp5
	 G2onTlyHTrb7HrG8qqnY9Ir0XcG/fag3wxmkNzRwepDzdPFBaHgrvtk8Xh2eoR0Ra01+8
	 4yaC/L08nSPKIt1aCnTGPh7Z1/L8eVopthxGi2dB8GTEcUMJhXqHl7maRSmQ3xMjBrDbG
	 j09vefWyWoa9gMs5LQfLARiqEGW5LdiQ9ZtaCtXxUIubmUDWUWTp0ou9GAC5WENUJXn5K
	 hVtjpkRBJltpPolMeih6adWMf+FLz9citZqFC5rOljACklc5+EC3u9PkLiSCrh/ySuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1WYlOkXU/KkjiWcAc48yn7mKkFo5CDJfcK00eMYOuAs=;
	b=evp6LfwPXM7MYgPcp0xuCjBFhujaP10prF0SVqy3EbUc/Oez1nq70ikD4+8922h1M0q8
	 eIvr1O0kuUn1GnJJNRwnfJgUqZahdWOfdyH+JzDfcMkhtX3LiihDvNKjFAjvXKDHPMvz5
	 XiQ+gg0Ly+N49aKyl2xzmaYsTdqbZiNOWTsOkAIFg7hzzeaI0epVb6ErKGC863y7y5qtj
	 9jAUsp7oiZ742m03PzFc74DfCxNB8U+ykhTwdAr0+s0lcaUs9eE2s0jj5LRX5Exh2opTp
	 LDqtuBDNn4iz28lBDeARtx/KQHfH5VJlEbswGUJ/PY1gq2mgfjfV2ojsRAg+pVsy3Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdB+f3bX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E47606A686;
	Wed,  9 Dec 2026 19:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdB+f3bX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54EAC1F01D45;
	Wed,  9 Dec 2026 19:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844887;
	bh=1WYlOkXU/KkjiWcAc48yn7mKkFo5CDJfcK00eMYOuAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gdB+f3bXr1/9VkkgCJ2qqZQ0OxRsukzfDmrHg8XDq7bOslhuv8ji0sCA5JTJOkynr
	 2rp2oVQR+QPffQBoCNdCgSGrxB5jrE2ULWK6eMtVHFqdMQQURZrQHFTToyueJ32JmE
	 67SkhfRZ0unpBlRiQ4xv0XnOOIHfbEC5HYJahmFdbHW4zU95855dG/u5s6MiIn1z5y
	 jEl9LdDpbLZfL4TIoVlY/0eW0PJpSk+RHYaUA12ihDa5AljBx/in5xhZVLUYQ3boqW
	 /WozXsa785lIHmGmtFmdWPz9a3D9/z44u18p6Idogl8ZNLhRiUMO1DuD6xNx3MgfKI
	 fQ0/gY7283Xjw==
Message-ID: <sashiko-outbox-259507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-3-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-3-0031e63a95bc@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 19:34:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dmaengine: qcom: bam: unlocked read and TOCTOU race in
  bam_prep_slave_sg()
- [Medium] dmaengine: qcom: bam: bam_chan_init_hw() lacks BAM_P_CTRL
  readback
- [Low] dmaengine: qcom: bam: missing linux/dmaengine.h include in
  qcom_bam_dma.h
--

commit 5e940af36afb53a7e00d2111af22448e7edb98e5
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

dmaengine: qcom: bam: Initialize idle pipes from slave config

This commit extends struct bam_fifo_config and bam_slave_config() to
optionally initialize an allocated, idle BAM pipe before any descriptors
are issued, fixing the pipe direction for subsequent transfers.

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index d8d99797c898c..b0f0b6135a06a 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c

[ ... ]

> +	if (initialize) {
> +		if (!bchan->initialized)
> +			bam_chan_init_hw(bchan, fifo->direction);
> +		bchan->config_initialized =3D true;
> +		bchan->config_direction =3D fifo->direction;
> +	}

[Severity: Medium]
Does bam_chan_init_hw() need a readback of BAM_P_CTRL before
bam_slave_config() returns to the client driver?

bam_chan_init_hw() enables the pipe with writel_relaxed() to BAM_P_CTRL
on a posted Device-nGnRE mapping and does not read the register back.
When called from bam_start_dma(), a write to BAM_P_EVNT_REG on the same
BAM peripheral followed immediately, which kept them ordered.

Here bam_slave_config() unlocks and returns directly to the client
peripheral driver, whose MMIO writes target a separate device (such as
QCE).  Without a readback from the BAM block, those peripheral writes
can overtake the posted pipe enable and break the pipe-before-peripheral
ordering that early initialization is meant to guarantee.

Reading back BAM_P_CTRL after writing it would flush the posted write to
hardware.

[ ... ]

> @@ -724,6 +774,10 @@ static struct dma_async_tx_descriptor *bam_prep_slav=
e_sg(struct dma_chan *chan,
>  		return NULL;
>  	}
> =20
> +	if (bchan->config_initialized &&
> +	    direction !=3D bchan->config_direction)
> +		return NULL;
> +
>  	/* allocate enough room to accommodate the number of entries */
>  	num_alloc =3D sg_nents_for_dma(sgl, sg_len, BAM_FIFO_SIZE);
>  	async_desc =3D kzalloc_flex(*async_desc, desc, num_alloc, GFP_NOWAIT);

[Severity: Medium]
Can concurrent bam_configure_channel() and bam_prep_slave_sg() calls
bypass the direction check here?

bchan->config_initialized and bchan->config_direction are written under
bchan->vc.lock, but bam_prep_slave_sg() reads them unlocked and only
acquires bchan->vc.lock later inside vchan_tx_prep():

CPU0                                CPU1
bam_prep_slave_sg(..., D2)
  sees config_initialized =3D=3D false
                                    bam_configure_channel(..., D1)
                                      lock(&bchan->vc.lock)
                                      desc_allocated is empty
                                      bam_chan_init_hw(bchan, D1)
                                      config_initialized =3D true
                                      config_direction =3D D1
                                      unlock(&bchan->vc.lock)
  vchan_tx_prep()
    lock(&bchan->vc.lock)
    adds D2 desc to desc_allocated  <-- direction not re-checked
    unlock(&bchan->vc.lock)

When that descriptor is later issued, bam_start_dma() sees
bchan->initialized set, skips bam_chan_init_hw(), and submits a D2
transfer to a pipe programmed for D1.

Separately, bam_configure_channel() writes config_initialized before
config_direction, so an unlocked reader on ARM64 can see
config_initialized set with a stale or zero config_direction and
spuriously return NULL.

Validating the direction under bchan->vc.lock when inserting the
descriptor would close both races.

> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_ba=
m_dma.h
> index 32a321ca0043e..7614320b3cf62 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h

[ ... ]

>  struct bam_fifo_config {
>  	u32 desc_fifo_size;
> +	bool initialize;
> +	enum dma_transfer_direction direction;
>  };

[Severity: Low]
Should include/linux/dma/qcom_bam_dma.h include linux/dmaengine.h now
that struct bam_fifo_config embeds enum dma_transfer_direction by value?

The header currently only includes asm/byteorder.h, so including
qcom_bam_dma.h standalone or before linux/dmaengine.h will fail to
compile with an incomplete type error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-codex-qce-=
dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com?part=3D3
