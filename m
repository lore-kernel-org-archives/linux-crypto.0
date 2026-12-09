Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846020;
	b=VSr4wZLZ+HAMGNaDJabGIzzljAjpcy4PHO54PNdg5nMVznK9wzcAN+7iUVL7QK3XPxWz
	 XZEmFmlfE4hcy3NzobXtVEcExyw2yHsdQvLPbXLHJYJpIAbcuOCYMfocLAOXpIpAWjSm6
	 YAxG3+F1A4uWfnZFquxVkswwhwllfb/eEusoYjLTXym5BwOsytUZ9j4qiPthxdUSNf3u9
	 z6V1JMT+O/BXiURozlIeb9yCyWbRQ3xSGMSf1t0or0Xr5oPJSnJhciNbG6vwLsmBGzpIh
	 ufpDkPnG5joLqC+cs5APxUnTRvJg3bsWQzWbMcBL2pOkMI16OI//ZDqt3H8giUdyYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h7lR2EMT9QAwCil7Rog68sdjZClkHm1iHyQTG51i+H8=;
	b=xjyTQXvkQAUrQyMVRMhxTfloX6IIu8IkC+WyfraMszUTeX5HYGIfwD+ZZBKa2fvInkAM
	 yB3iLw8q40FDpoDKbCI5UZji88FedhbKlDnY3DSkaOSise0aX/yK23sT7/nmiPqM9h1Or
	 Khq/zgWo+E+AZrRP6vk/mt4JDh/ZtHvfKSrSGODKDaCpFtCJOPMown2I4OmgoFW/TpFWq
	 7U+qohmoib+N2eJLkrr7cYFaZV/vSIz42tkHFmkZE3Fqx1dO7++3DMO2mmOoKSL/d+kEq
	 b0OifMuXWyLH4wlUEf2EgwxhPPbF2zzWAq2lPcwWjzsnj4Md/GhoUVCifmv1wYKqNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZFkqR6a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3FD606A325;
	Wed,  9 Dec 2026 19:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZFkqR6a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D161F00936;
	Wed,  9 Dec 2026 19:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846019;
	bh=h7lR2EMT9QAwCil7Rog68sdjZClkHm1iHyQTG51i+H8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HZFkqR6a+Y6sCio8yZTOQOjmwSZYmfsBe7JoFSl53UPNvbN3sPclV/lN0ZJzSUe+e
	 yh8+wcthxQ3VLaApR2XC9zsIJryYjYyMmstSLPZ06hYk7DYgUrIlf7JFbWbuy6gRu/
	 9RFkMCC7qeZ4licF46zzYqZp+Ni4NlsNDr1jxBTZx9kCBy1DkQ0kxeqc3VTrHBUbXv
	 mUSsBnuHBeEZ0JwCxzUEm/z16xjfz6IFrL/xPaluUDeZBKNc9sCwQyiZdbpyUW5Qg8
	 hh7BkirhhPDiQL12K03u46BiLHEeUkw0XRiqwgqdJYbzjnHC2QsFPzWggWgMcgaekQ
	 ffZLLyabot1Lg==
Message-ID: <sashiko-outbox-259564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] crypto: qce: Configure Crypto6 before issuing
 data DMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-4-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-4-0031e63a95bc@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 19:53:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] crypto: qce: redundant per-request qce_dma_initialize() calls
  on Crypto6
- [Medium] crypto: qce: qce_dma_initialize() failure skips ahash req
  restoration
- [Low] crypto: qce: duplicated config_before_dma ordering across
  algorithm handlers
--

commit 06ae477f8bec15da3949d458206f19b31f3e68c0
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Configure Crypto6 before issuing data DMA

This commit initializes idle BAM pipes before preparing descriptors on
Crypto6 and reorders qce_start() ahead of qce_dma_issue_pending() across
the skcipher, ahash, and AEAD request handlers.

> diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
> index 2065c46162c21..101d39f26e1fc 100644
> --- a/drivers/crypto/qce/aead.c
> +++ b/drivers/crypto/qce/aead.c
> @@ -466,12 +466,16 @@ qce_aead_async_req_handle(struct crypto_async_reque=
st *async_req)
>  	if (ret)
>  		goto error_unmap_src;
> =20
> -	qce_dma_issue_pending(&qce->dma);
> +	if (!qce->config_before_dma)
> +		qce_dma_issue_pending(&qce->dma);
> =20
>  	ret =3D qce_start(async_req, tmpl->crypto_alg_type);
>  	if (ret)
>  		goto error_terminate;
> =20
> +	if (qce->config_before_dma)
> +		qce_dma_issue_pending(&qce->dma);
> +
>  	return 0;
> =20
>  error_terminate:

[Severity: Low]
Can this config_before_dma ordering be moved into a shared helper?

The exact same sequence around qce_dma_issue_pending() and qce_start() is
repeated in sha.c:qce_ahash_async_req_handle() and
skcipher.c:qce_skcipher_async_req_handle().  Centralizing it in a single
helper would keep the Crypto5/Crypto6 ordering in one place.

> diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
> index 5f17974be28f6..51eefdb96593e 100644
> --- a/drivers/crypto/qce/core.c
> +++ b/drivers/crypto/qce/core.c
> @@ -127,7 +127,11 @@ static int qce_handle_queue(struct qce_device *qce,
>  		return ret;
>  	}
> =20
> -	err =3D qce_handle_request(async_req);
> +	/* Keep pipe initialization separate from advertising data to Crypto6. =
*/
> +	if (qce->config_before_dma)
> +		err =3D qce_dma_initialize(&qce->dma);
> +	if (!err)
> +		err =3D qce_handle_request(async_req);
>  	if (err) {
>  		pm_runtime_put_autosuspend(qce->dev);
>  		qce->result =3D err;

[Severity: Medium]
Does a qce_dma_initialize() failure leave an ahash request with modified
req->src and req->nbytes?

qce_ahash_update() and qce_ahash_final() overwrite req->src with rctx->sg
and update req->nbytes before enqueueing the request.  Those fields are
only restored on error in qce_ahash_async_req_handle()'s
error_restore_req path.

If qce_dma_initialize() fails here, qce_handle_request() is skipped and
done_work completes the request directly, returning the caller's
ahash_request with req->src still pointing at driver-private rctx->sg.

[ ... ]

> diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
> index 7ec08218f6f08..d6f2fbdd0713d 100644
> --- a/drivers/crypto/qce/dma.c
> +++ b/drivers/crypto/qce/dma.c
> @@ -160,6 +160,25 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struc=
t scatterlist *rx_sg,
>  	return ret;
>  }
> =20
> +int qce_dma_initialize(struct qce_dma_data *dma)
> +{
> +	struct bam_fifo_config fifo =3D {
> +		.initialize =3D true,
> +		.direction =3D DMA_MEM_TO_DEV,
> +	};
> +	struct dma_slave_config cfg =3D {
> +		.peripheral_config =3D &fifo,
> +		.peripheral_size =3D sizeof(fifo),
> +	};
> +	int ret;
> +
> +	ret =3D dmaengine_slave_config(dma->rxchan, &cfg);
> +	if (ret)
> +		return ret;
> +	fifo.direction =3D DMA_DEV_TO_MEM;
> +	return dmaengine_slave_config(dma->txchan, &cfg);
> +}
> +
>  void qce_dma_issue_pending(struct qce_dma_data *dma)
>  {
>  	dma_async_issue_pending(dma->rxchan);

[Severity: Medium]
Does qce_dma_initialize() need to run on every Crypto6 request from
qce_handle_queue()?

In bam_configure_channel(), bam_chan_init_hw() only runs when
!bchan->initialized, which stays set until bam_free_chan().  Every
request after the first still invokes bam_slave_config() twice, adding
two BAM runtime PM get/put cycles and two bchan->vc.lock acquisitions.

It also sets bchan->reconfigure =3D 1 on both channels so bam_start_dma()
re-runs bam_apply_new_config() every time; on a locally controlled BAM,
the zeroed maxburst fields in cfg overwrite BAM_DESC_CNT_TRSHLD with 0.

Guarding qce_dma_initialize() with a one-shot flag or calling it once
after qce_check_version() would avoid this per-request overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-codex-qce-=
dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com?part=3D4
