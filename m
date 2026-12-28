Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456782;
	b=y85LLWyBaJpOH3LRqEoaHFG3TGBwoDQ/FpFfDn9oRPzSpJKi+QO1Z29ebM6hRNKNbdB5
	 qumq35DT+Z1y1diK+bHp1Qr6oXYuooaHxWumlFH3poy6Z44RCfq5Hj/oylsk+H4Mk4fVY
	 Nz6Y1Y3xayZfanlheajAW5SDrG8Mk2hUXVM8mwiI/O4mWabWii9wubykCGq8cM/tFC/Zu
	 TJmiackmanVo6TDW2uGnRsA9qLrs8OXzZrvSNkSLUZoQXyI+tzntk6pNlxBG8MGMbbSPv
	 aDjI7kURm4sK6yY/DeX8d9KewsXsrRE5UxTyeITu7+GcagfmhHatblsLZX893alY7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M3yGhtcGrI0AMbksa3dDYVna8ljn2dopbw4sslfUnMg=;
	b=LUnGyW7bO6eGWFW2YeVRBPVmylbELaI8z4hIkCpgish/ywjzQhCXXkYfl96eOI88uDjj
	 RP3yrNmmHMvDIqiJREnlMBDQ37UaMAWTFtbf+UjVV0WqOEcPREdYHNebuufRJbJ9Gsy8P
	 G22Akhb/LBnj4GEQrb2yQ2QpZWHvOcPhiixYc7grYYvz/A3UhcBVgmH18WMliGXA1moqh
	 fdYtVRrrqhZEEs121Vd8HQhYtzohJdOVflYT+94f3ioZMxRhdC4h3rxPPobEUvUW46ipd
	 /tzMZzL28t/PgBpojmCTwHDmp+xYISwBfHx/xGmfQQZ0ncPRI4CB0dRmSt1x16mY/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TktMPHp8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8722E606A684
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TktMPHp8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2CB1F000DA;
	Mon, 28 Dec 2026 11:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456782;
	bh=M3yGhtcGrI0AMbksa3dDYVna8ljn2dopbw4sslfUnMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TktMPHp8Chces3tbi30YuTJ+Xk/FXJ5IoJYDuI6j1LYV/cVkUlh2G6svM1bVwexhu
	 MMv0qJFWhqu9QgZt4TVB14EdOaN6z1X26FFYTQq0PXh7FCPQS6P7n5sbgc0k/l29IV
	 MlVBtbxDy/sSWq4oNIUXgP6ERu1U6xdbg7fb6nAIHx/cVC1QEUdaZoPkkhsOstNz53
	 QbdIukWQW/5X+JwAy/5mKuj2TNXebvwN7Z9uh5M8k78tp/gp5+VXXTwb6PBnRNDvPH
	 rvpvr4T1Ow3zeLM/CU9qh+Om0AeE8PfPv0SA3biTK8peK3/xpL1q0OFEiEhrhvWUgr
	 s+TDHMTJCLkEA==
Message-ID: <sashiko-outbox-290293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 23/25] crypto: sa2ul - route requests through
 crypto_engine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-23-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-23-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:19:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] crypto: sa2ul: GFP_KERNEL alloc in sa_run() causes reclaim
  deadlock
- [High] crypto: sa2ul: crypto_engine_alloc_init() throttles depth, RT,
  and qlen
- [Medium] crypto: sa2ul: hot-path request_lock and dma_lock overhead
  per request
- [Low] crypto: sa2ul: false sharing across hot-path fields in struct
  sa_crypto_data
--

commit 13690d42af1c7326d749c8dc81a28cd8ccee2620
Author: Manorit Chawdhry <m-chawdhry@ti.com>

crypto: sa2ul - route requests through crypto_engine

This commit routes skcipher, ahash, and AEAD requests through
crypto_engine so they are queued and executed from a sleepable kworker
context, and adds teardown synchronization around DMA cancellation.

> diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
> index 0867b53de49cc..fb4d9ada7aa76 100644
> --- a/drivers/crypto/sa2ul.c
> +++ b/drivers/crypto/sa2ul.c

[ ... ]

> @@ -1226,12 +1254,77 @@ static int sa_cipher_run(struct skcipher_request =
*req, u8 *iv, int enc)

[ ... ]

> +static int sa_run_one(struct sa_req *req)
> +{
> +	struct sa_crypto_data *data =3D req->ctx->dev_data;
> +	int ret;
> +
> +	mutex_lock(&data->dma_lock);
> +	ret =3D READ_ONCE(data->stopping) ? -ESHUTDOWN : sa_run(req);
> +	mutex_unlock(&data->dma_lock);
> +	if (ret =3D=3D -EINPROGRESS)
> +		return 0;

[Severity: High]
Can calling sa_run() from the crypto_engine kworker deadlock under memory
pressure?

sa_run() allocates rxd and calls sg_split() with GFP_KERNEL whenever
CRYPTO_TFM_REQ_MAY_SLEEP is set.  Because cbc-aes-sa2ul registers at
cra_priority 30000 without CRYPTO_ALG_ALLOCATES_MEMORY, dm-crypt and
ecryptfs select it, and offloading requests to engine->kworker drops any
caller PF_MEMALLOC_NOFS or PF_MEMALLOC_NOIO scope:

crypto_pump_requests()
  engine->cur_req =3D req
  sa_run_one()
    mutex_lock(&data->dma_lock)
    sa_run()
      kzalloc_obj(*rxd, GFP_KERNEL)
        direct reclaim -> dm-crypt swap / ecryptfs writeback
          sa_cipher_run() -> crypto_transfer_skcipher_request_to_engine()
          wait for crypto completion  <-- engine->kworker is blocked here

With retry_support disabled, the engine cannot dequeue the reclaim request
while engine->cur_req is active, hanging memory reclaim system-wide.
Using GFP_ATOMIC in sa_run() or a mempool under memalloc_noio_save() would
avoid re-entering I/O from the engine worker.

[ ... ]

> @@ -1252,34 +1345,51 @@ static int sa_cipher_run(struct skcipher_request =
*req, u8 *iv, int enc)
>  		return ret;
>  	}
> =20
> +	rctx->enc =3D enc;
> +
> +	spin_lock_irqsave(&ctx->dev_data->request_lock, flags);
> +	ret =3D ctx->dev_data->stopping ? -ESHUTDOWN :
> +		crypto_transfer_skcipher_request_to_engine(ctx->dev_data->engine, req);
> +	spin_unlock_irqrestore(&ctx->dev_data->request_lock, flags);
> +	return ret;
> +}

[Severity: Medium]
Does wrapping crypto_transfer_*_request_to_engine() in request_lock and
sa_run() in dma_lock add avoidable hot-path lock contention?

sa_cipher_run(), sa_sha_run(), and sa_aead_run() take the per-device
request_lock with IRQs disabled solely to check stopping against teardown,
and hold it across crypto_transfer_request(), which already acquires
engine->queue_lock with IRQs disabled and calls kthread_queue_work() to
wake the kworker.  This extends IRQ-off latency and serializes submitting
CPUs on every request.

Similarly, sa_run_one() acquires data->dma_lock on every request solely to
synchronize with one-shot sa_stop_engine(), even though do_one_request()
is already serialized on engine->kworker.

[ ... ]

> @@ -2300,6 +2483,18 @@ static int sa_ul_probe(struct platform_device *pde=
v)
>  	if (ret)
>  		goto destroy_dma_pool;
> =20
> +	spin_lock_init(&dev_data->request_lock);
> +	mutex_init(&dev_data->dma_lock);
> +	dev_data->engine =3D crypto_engine_alloc_init(dev, 0);
> +	if (!dev_data->engine) {
> +		ret =3D -ENOMEM;
> +		goto release_dma;
> +	}

[Severity: High]
Does crypto_engine_alloc_init(dev, 0) regress SA2UL throughput, tail
latency, and burst handling?

crypto_engine_alloc_init() sets retry_support to false, limiting the
driver to one in-flight request (engine->cur_req).  Previously, concurrent
requests overlapped DMA setup and allowed k3-udma's udma_ring_irq_handler()
to chain the next queued descriptor directly in hardirq; now SA2UL sits
idle across the full completion tasklet, kworker wakeup, and sa_run()
setup path on every request.

Passing rt=3D0 also leaves engine->kworker at SCHED_NORMAL rather than
real-time priority, adding non-RT scheduling hops per request under CPU
contention.  Finally, CRYPTO_ENGINE_MAX_QLEN caps the queue at 10 entries,
so bursts of more than 10 concurrent non-backlogging requests (such as
IPsec/XFRM) now fail with -ENOSPC in crypto_enqueue_request().

> diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
> index 7a5ba53ce3e00..0fd23dd3d0b36 100644
> --- a/drivers/crypto/sa2ul.h
> +++ b/drivers/crypto/sa2ul.h

[ ... ]

> @@ -172,6 +179,11 @@ struct sa_crypto_data {
>  	struct dma_chan		*dma_rx1;
>  	struct dma_chan		*dma_rx2;
>  	struct dma_chan		*dma_tx;
> +	struct crypto_engine	*engine;
> +	struct sa_rx_data	*rxd;
> +	spinlock_t		request_lock; /* request admission */
> +	struct mutex		dma_lock; /* DMA setup and cancellation */
> +	bool			stopping;
>  };

[Severity: Low]
Do these new fields in struct sa_crypto_data cause false sharing across
CPUs?

On 64-bit ARM64, engine, rxd, request_lock, dma_lock, and stopping all
share the same 64-byte cacheline.  On every request, submitting CPUs dirty
request_lock while reading engine and stopping, the engine kworker CPU
dirties dma_lock and writes rxd, and the DMA completion tasklet CPU clears
rxd and reads engine, bouncing that cacheline across up to three CPUs.

Separating the read-mostly fields from the independently dirtied locks and
rxd (for example with ____cacheline_aligned_in_smp) would avoid this
coherency traffic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D23
