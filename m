Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297357;
	b=Z4VZjnyVcSjAsp7VFecBDA4bP+eaSFrI678X9YUPXGH1ocsfTTgTQB0ZliOppsEsD0oC
	 0/GUq9hTZvNryKflOaGBW97Oz1TtJj/ta6vWKI/SfsLhm9WBkU9baaqTLXJ0i7YoBQzIt
	 6wEcJXtPDGRbYVTZ827cAVCipXjMlBo2VHU3giiv+mZYP6vwlb3OPjya7K6NNi1m8a8WR
	 g5EAVhk23zFQqMfSzxtEI7eEVjxVXw4GOoCrxGoigtagKQELuCozQrgvDXhNAos/X98Lo
	 5cdj7jkFOT++DNFu5kUW0z0H3ef9Rhd48yhEOqYgcx/IkS2HY1q68yYapzSHzrBANTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v/5OBPhNG98fyqa0uQypfGcoOirse0NhrLSj+7fpA5s=;
	b=L3U30JuIkuhI8AjfVrvamHSWV3udMjX/dD9F6Tv74HmCuZc+A55RbkO6hZos9vPseHvL
	 8Yh46COLZzIOl+tVhFeo/7A8gE18cKXXH51i7fsvsneEx+8e4K+4UPUiTCB+tNwN+zXWZ
	 49WCkA07M/731bZ/bZ2KOyuF+S8I/pWl49WPYy2SAHnVinRIscrLULH076bHQPqfsROuQ
	 BlaTg1WQX5lnkcyy+ohYkWUOcFCt8+q7762KRYDGPqNlnLs853b239QZLb+QI9fbU6iat
	 opQ04JEkNqmutTlBRiFg+dZ8eyUQjj8KELYlq1P7bqP+Tclttv87Ypr2PS/xVqzKVaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3jiEAOY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4A0606A31D;
	Tue, 15 Dec 2026 01:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3jiEAOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901321F00936;
	Tue, 15 Dec 2026 01:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297357;
	bh=v/5OBPhNG98fyqa0uQypfGcoOirse0NhrLSj+7fpA5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G3jiEAOY6EVxPHWCXSRT6L5HStXnqBxYCo0KzJDMRoelsxykDCBE8wTdrhJwfOOmk
	 si0Ys+Y3JmuS7ASLB7YAEPoiVgsyifgs/318Si2TPCVwL/JdXoMG4GTFT4FFzG9F3g
	 W3rbE5PZlR3Vqpbsxsgcq5MG4vu0a0KJW1YphlDc+W7W67MzQoLnYlTwmKQvMkDpgK
	 sImYdpu91i5NPgQGGhhjrdED5rW2TqFiSPLCmgt+LRCj6emtY+SG7qqAjyRUeZ9eUD
	 tS7e0xMTipEox1YXlmK5yxQQa1wVKBDX8UBAfUzI0n4QHpphUgltZWgdfgqQPo00Qu
	 e7DULGXLNDV3A==
Message-ID: <sashiko-outbox-269748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/9] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 01:15:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dmaengine: qcom: bam: stale bchan->paused causes -EBUSY after
  reset or free
- [Medium] dmaengine: qcom: bam: UAF and double free after
  vchan_tx_prep() lock drop
- [Medium] dmaengine: qcom: bam: double spin_lock_irqsave in
  bam_prep_slave_sg()
- [Low] dmaengine: qcom: bam: commit message omits peripheral-only
  config change
--

commit d2daf0dae3ed5c4740d21d0ab3bb47dcb143b902
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

dmaengine: qcom: bam: Initialize idle pipes from slave config

This commit extends struct bam_fifo_config and bam_slave_config() to allow
early initialization of an allocated, idle BAM pipe before peripheral
configuration. It also validates the transfer direction in
bam_prep_slave_sg() against the configured pipe direction and skips updating
ordinary slave parameters when peripheral_config is provided.

> Clients that do not request early initialization retain the existing
> behavior.

[Severity: Low]
Is this statement still accurate after the v3 change to
bam_configure_channel()?

bam_configure_channel() now skips copying cfg into bchan->slave and setting
bchan->reconfigure =3D 1 whenever peripheral_config is non-NULL, even when
fifo->initialize is false (such as qce_dma_configure_fifo() from commit
"crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB"). That peripheral-only
contract is only mentioned under "Changes in v3" below the tear-off line, so
it will be dropped from the commit message when applied.

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index d8d99797c898c..6676df845bf97 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c

[ ... ]

> @@ -655,45 +660,93 @@ static void bam_free_chan(struct dma_chan *chan)
>  	pm_runtime_put_autosuspend(bdev->dev);
>  }
> =20
> +static int bam_configure_channel(struct bam_chan *bchan,
> +				 struct dma_slave_config *cfg,
> +				 const struct bam_fifo_config *fifo)
> +{

[ ... ]

> +	if (initialize) {
> +		if (!bchan->fifo_virt)
> +			return -ENXIO;
> +		if (bchan->paused || bchan->head !=3D bchan->tail ||
> +		    !list_empty(&bchan->desc_list) ||
> +		    !list_empty(&bchan->vc.desc_allocated) ||
> +		    !list_empty(&bchan->vc.desc_issued) ||
> +		    !list_empty(&bchan->vc.desc_submitted))
> +			return -EBUSY;

[Severity: Medium]
Can a stale bchan->paused cause early pipe initialization to fail with
-EBUSY after a channel reset or reallocation?

bam_pause() sets bchan->paused =3D 1 and only bam_resume() clears it.
bam_reset_channel() resets the pipe hardware via BAM_P_RST and clears
bchan->initialized, and bam_free_chan() resets fifo_size and
config_initialized, but neither clears bchan->paused.

If a client pauses a channel and then terminates transfers via
bam_dma_terminate_all() or frees and reallocates the channel without calling
dmaengine_resume(), bchan->paused remains stuck at 1 and subsequent
initialize requests fail with -EBUSY. Clearing bchan->paused in
bam_reset_channel() would keep software state in sync with the hardware
reset.

[ ... ]

> @@ -767,7 +821,22 @@ static struct dma_async_tx_descriptor *bam_prep_slav=
e_sg(struct dma_chan *chan,
>  		} while (remainder > 0);
>  	}
> =20
> -	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
> +	tx =3D vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
> +	/*
> +	 * Once published, desc_allocated prevents an idle initialization.
> +	 * Recheck under the same lock to catch configuration before publish.
> +	 */
> +	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
> +		if (bchan->config_initialized &&
> +		    direction !=3D bchan->config_direction) {
> +			list_del(&async_desc->vd.node);
> +			tx =3D NULL;
> +		}
> +	}
> +	if (!tx)
> +		kfree(async_desc);
> +
> +	return tx;
>  }

[Severity: Medium]
Can dropping bchan->vc.lock inside vchan_tx_prep() cause a use-after-free
and double free of async_desc?

vchan_tx_prep() adds async_desc->vd.node to bchan->vc.desc_allocated and
releases bchan->vc.lock. If a concurrent bam_dma_terminate_all() runs before
bam_prep_slave_sg() reacquires the lock, it splices desc_allocated and frees
async_desc without clearing config_initialized:

CPU0                                CPU1
bam_prep_slave_sg()
  vchan_tx_prep()
    lock(&bchan->vc.lock)
    list_add_tail(..., &desc_allocated)
    unlock(&bchan->vc.lock)
                                    bam_dma_terminate_all()
                                      lock(&bchan->vc.lock)
                                      vchan_get_all_descriptors()
                                      unlock(&bchan->vc.lock)
                                      vchan_dma_desc_free_list()
                                        list_del(&vd->node)
                                        kfree(async_desc)
  lock(&bchan->vc.lock)
  list_del(&async_desc->vd.node)    <-- use-after-free / list corruption
  unlock(&bchan->vc.lock)
  kfree(async_desc)                 <-- double free

Publishing the rejected descriptor onto desc_allocated during that window
can also cause a concurrent idempotent bam_slave_config() with initialize
set to fail spuriously with -EBUSY.

Validating bchan->config_initialized and bchan->config_direction before
inserting async_desc->vd.node onto desc_allocated under a single
bchan->vc.lock critical section would avoid publishing rejected descriptors.

[Severity: Medium]
Does this also add an unnecessary second spin_lock_irqsave() on
bchan->vc.lock in the bam_prep_slave_sg() hot path?

vchan_tx_prep() already acquires and releases bchan->vc.lock with
spin_lock_irqsave(), and the added scoped_guard immediately acquires it a
second time on every descriptor preparation across all BAM clients (such as
QCE, QUP I2C/SPI, and QPIC NAND), even when early pipe initialization is
never used. This adds extra interrupt disable/enable overhead and contention
against process_channel_irqs() in hardirq context; performing the direction
check and list insertion under a single lock acquisition would eliminate
the extra lock cycle as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-codex-qce-=
dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com?part=3D3
