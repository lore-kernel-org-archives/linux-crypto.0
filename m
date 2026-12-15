Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297841;
	b=T0VGCQPjlVGHt+jTKgkI4AwPqKRoZNgs0NvV5PR0ditxdg0pgrZXNtEwWsR9cHLnGj7Z
	 WhEliW4QzwY56NGjWKlofa5VvdoaBOq6Q4lghka/WHO/pzsPZrNzj8Y66V3dSM+nwVWk1
	 5WAxcn9vM9qYUN7NcABRX/4dv4gOcc5xaUlxuiAthJLIFM5dabXz5AtWBUeY68uVBxg/9
	 3/ybRe4Pr6N5MH9gC0ycO00skvpFE9LaX9WImduuyfXj6+C/uMwWoLGuwImAjIzzMFLzO
	 86aYOTgq8GtXkHlfFec8oKKkfPUndkbDJ4QHpK7bYqnd6GYDmfLfr7rplevDZbXIXbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N2zgLUKx/aKySYTEt9nPZKgfeTldwLEzrFXz1gsz0wQ=;
	b=eugcKKJuhHTelkDr1CLRyXkm1oGMN13mZEwZwcYDVMMua/j1fEl+4laoQwnCP+bVLtZC
	 FPk+RKqEUYhshpxMYpPFrH1Z/342+hISnsIIgxuBfCl1NI1ygFBm5peoypi6dXhvuRpRS
	 fENP5D2SAizFx3aS5aeeF0EAgyFjunBil6e9MsruEFi40JYqXlgj+9mtSZYfe3wPMQrZK
	 MC1aARmnGwxYk02YtTRtuGatVbtWkezCPf2S5AorB+AUU5thof0Vn0hk711gIhfTVI3/0
	 keK8e7DZsTVybIJ4x9XRnkNFgt58QRZcPBN/5XfrF4JeHG2xylsNX75A9k4JK9qIPug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA551BO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10433606A31D;
	Tue, 15 Dec 2026 01:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA551BO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8B11F01564;
	Tue, 15 Dec 2026 01:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297840;
	bh=N2zgLUKx/aKySYTEt9nPZKgfeTldwLEzrFXz1gsz0wQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MA551BO6ziRXnjF6YGL/UfA4GKBr2mWNm2GamF1QvjZ4kymOLYLYLyKiuOAanrMQB
	 0WdzE4ccs1yNfyqTqZNzBPxZB8sNz13dvEv28p0nVFXOBtIXqOwEhHdA6vRGyI/qKE
	 1tqkBPRIWd6oUd2iaI9MSDtRr5YDjFZGOwr69yme19KL/ltR2gwv1k2803uwmJf/b1
	 Giy04h0HZ5tlLUNbZxf3Jgo8xXDCmPzhx8hET8Cgx+9czASw0XycC21Oc4oBCMoqWF
	 kJ1TZG9oRkSFWsYxifFMY2ycewo4y9P365xUL8QcdPK70tAnym55Y8eEvpCMOmuMxo
	 nPDjf5UszVvIw==
Message-ID: <sashiko-outbox-269755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] crypto: qce: Bound hash input DMA to the current
 segment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-2-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-2-fba1486dbf2c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 01:23:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: qce: GFP_KERNEL from dequeued req flags in
  qce_ahash_prepare_src()
- [Low] crypto: qce: unnecessary restore_req hook and duplicated restore
  in sha.c
--

commit ef5833631a516d44ced5b9186cf5885f4ad73f8c
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Bound hash input DMA to the current segment

This commit builds a bounded source scatterlist table for QCE ahash
requests so DMA only maps the active hash segment, advertises
CRYPTO_ALG_ALLOCATES_MEMORY, and restores modified caller request fields
on error paths including runtime PM failure and rejected enqueue.

Link: https://lore.kernel.org/all/sashiko-outbox-242399@kernel.org/

[ ... ]

> diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
> index 6eda6e617b811..4d1d8c929c013 100644
> --- a/drivers/crypto/qce/core.h
> +++ b/drivers/crypto/qce/core.h
> @@ -56,12 +56,14 @@ struct qce_device {
>   * @register_algs: invoked by core to register the algorithms
>   * @unregister_algs: invoked by core to unregister the algorithms
>   * @async_req_handle: invoked by core to handle enqueued request
> + * @restore_req: restore caller fields if dispatch fails before the hand=
ler
>   */
>  struct qce_algo_ops {
>  	u32 type;
>  	int (*register_algs)(struct qce_device *qce);
>  	void (*unregister_algs)(struct qce_device *qce);
>  	int (*async_req_handle)(struct crypto_async_request *async_req);
> +	void (*restore_req)(struct crypto_async_request *async_req);
>  };

[Severity: Low]
Does struct qce_algo_ops need an ahash-only restore_req callback?

restore_req, qce_restore_request() in core.c, and qce_ahash_enqueue() only
exist to undo sha.c overwriting caller-owned req->src and req->nbytes
before enqueueing.  Outside sha.c, req->src is never read for ahash and
req->nbytes is only read in qce_setup_regs_ahash(), so keeping the active
segment pointer and length in struct qce_sha_reqctx would avoid mutating
caller fields and drop the extra core plumbing altogether.

If the in-place mutation is kept, qce_ahash_async_req_handle() at
error_restore_req and qce_ahash_done() still duplicate the two restore
assignments inline instead of calling qce_ahash_restore_req().

[ ... ]

> diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
> index 1f929b8d7c5a8..74cb3aa3234da 100644
> --- a/drivers/crypto/qce/sha.c
> +++ b/drivers/crypto/qce/sha.c

[ ... ]

> +static int qce_ahash_prepare_src(struct ahash_request *req)
> +{
> +	struct qce_sha_reqctx *rctx =3D ahash_request_ctx_dma(req);
> +	struct scatterlist *sg;
> +	gfp_t gfp;
> +	int ret;
> +
> +	rctx->src_nents =3D sg_nents_for_len(req->src, req->nbytes);
> +	if (rctx->src_nents <=3D 0)
> +		return rctx->src_nents ?: -EINVAL;
> +
> +	gfp =3D (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
> +		GFP_KERNEL : GFP_ATOMIC;
> +	ret =3D sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);

[Severity: Medium]
Can sg_alloc_table() sleep in atomic context here when qce_handle_queue()
dequeues a different caller's request?

qce_handle_queue() runs qce_handle_request() -> qce_ahash_async_req_handle()
-> qce_ahash_prepare_src() synchronously on the current enqueuer's call
stack, using the head of qce->queue rather than necessarily the caller's
own request.  If a sleepable caller enqueues a request with
CRYPTO_TFM_REQ_MAY_SLEEP set and an atomic caller without that flag (such
as net/ipv4/ah4.c:ah_output()) later enters qce_handle_queue() when
qce->req is NULL and dequeues it, sg_alloc_table() is called with
GFP_KERNEL in atomic context and can sleep in direct reclaim.

Using GFP_ATOMIC unconditionally here, or deriving gfp from the current
execution context instead of the dequeued request's flags, avoids sleeping
while atomic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-codex-qce-=
dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com?part=3D2
