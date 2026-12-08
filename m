Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742598;
	b=qw2K4hDWhclVv57qn9WeJ3nBM5qRj9qluvy0/Tx9JEhE9IxvZWXqK7HlD7poqJrzi0Qz
	 gwGMmUFXqJHtOd9HYyVGqa03WsAOFZF7WwQZCTy7ukzLbcI4dTR8c2u/vYyAIVbyaxV8T
	 piGyRyJ1jdp2Pjtx4nV7B91ZD1ZGDM6Rmo9jnIaPqdDIabiaKWqgEopJldpUuYwuVt+5k
	 PD0vcdbT/NASgpGAqq8x9BF79H7lMl17mm0DKRR5uBd8Ltq6k0BXqZPce4J+EGq/rPJuS
	 VacEk26N+PM/zkKFSIo6Cp0TKniIr4fNbuUqyGrzxKVwmaSZXftR4kBO0mPaQ8O7Gyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A1/BqRjyC0UuC3fvVY/TKfW9Uz3OTBlhjTP+QY2rxs8=;
	b=xA24V/1Qtz2fewjloz9fWj7/nv/JckvBJuTgOvXqcKsxohf3UN9XdCuTeSN6+v/llzHe
	 BiOyNgplUnz9zzOkwzA/EL5t17oBuR02AONtpqsEctP+YMQhDKII85XNNj7TuSkrbBCFR
	 eITD1NZXm0UWn21BWRUa+EhoYHuPO4fBUHRFKwQd7e1gppOR39IbNPfGFEfUBsSTngPZ8
	 6KBoM5S4Sm/HNWG6yHBQ5FMVUcH4zdyYOHdBvqnAVPg9de73bjBOY41TBhLBubY+vLRUL
	 +I9B8oOIDehJrqf+0+Fn2SMQXwCvLocWchRBktCIFPLB3Oj1QIo/bbd4TtJlUBam3OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJoYkdqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB1E606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 15:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJoYkdqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A9E1F0092B;
	Tue,  8 Dec 2026 15:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742598;
	bh=A1/BqRjyC0UuC3fvVY/TKfW9Uz3OTBlhjTP+QY2rxs8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VJoYkdqhPTlOWS5MtCZOT7EuLj8as0PzbzOiJ5LsvtJv382MpFO6bn6zvauo+l/Rs
	 p/aX+22s3IQakm9bgbBXdNEUI5uObxCua+ZBTgTLcxIL5vBprwvZb15Uys5souS6/v
	 1Gftb9Vs6nNZlp9fmki2c8ljDJZSMT+JmoFUcpvVUWVCoqTW7EFWvcA75Tugn+yTJ5
	 3rf+o9GMjYxEN+8jdTdl6rspRQn2kXwX2Cf40rNdKs6hDWR6Mp8w0sb/4y/uwRjht/
	 UUGcgg91c/JeI39a/FeIOc5mlGGeefnhSGDT2ST5BAuFWGyc6x6TZDDO4W46O0Du7e
	 lAcrrhUBwonMQ==
Message-ID: <sashiko-outbox-256845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] crypto: hisilicon/zip - adapt to use crypto
 engine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chenghai Huang" <huangchenghai2@huawei.com>, herbert@gondor.apana.org.au, davem@davemloft.net
Cc: linux-crypto@vger.kernel.org, liulongfang@huawei.com, qianweili@huawei.com, wangzhou1@hisilicon.com, linwenkai6@hisilicon.com, jmhautbois@baylibre.com
In-Reply-To: <20261208141644.433987-7-huangchenghai2@huawei.com>
References: <20261208141644.433987-1-huangchenghai2@huawei.com>
 <20261208141644.433987-7-huangchenghai2@huawei.com>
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
Date: Tue, 08 Dec 2026 15:09:55 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] crypto: hisilicon/zip: retry_support causes 100% CPU spin on
  full SQ
- [High] crypto: hisilicon/zip: direct fast path starves queued requests
  in engine
- [High] crypto: hisilicon/zip: hisi_qm_del_list() before drain hides
  active VFs
- [Medium] crypto: hisilicon/zip - excessive crypto_engine kthread
  fan-out per device
- [Medium] crypto: hisilicon/zip: unconditional kthread wakeup in
  hisi_zip_acomp_cb()
--

commit 91773d312ca1fdea422ab21e6fc08d8219d5c640
Author: Chenghai Huang <huangchenghai2@huawei.com>

crypto: hisilicon/zip - adapt to use crypto engine

This commit migrates the HiSilicon ZIP driver to the crypto_engine framework
so requests that hit a full hardware queue are parked and retried instead of
failing immediately.

> diff --git a/drivers/crypto/hisilicon/zip/zip.h b/drivers/crypto/hisilico=
n/zip/zip.h
> index b83f228281ab1..6062c86818330 100644
> --- a/drivers/crypto/hisilicon/zip/zip.h
> +++ b/drivers/crypto/hisilicon/zip/zip.h
> @@ -8,6 +8,10 @@
> =20
>  #include <linux/list.h>
>  #include <linux/hisi_acc_qm.h>
> +#include <crypto/engine.h>
> +
> +#define HZIP_MAX_CRYPTO_ENGINE	64
> +#define HZIP_CTX_Q_NUM_DEF	2

[Severity: Medium]
Should HZIP_MAX_CRYPTO_ENGINE be much smaller than 64?

hisi_zip_alloc_crypto_engine() eagerly spawns min_t(u32, qm->qp_num,
HZIP_MAX_CRYPTO_ENGINE) kthread workers for every probed PF and VF.  With
the default pf_q_num of 64, each PF creates 64 idle kthreads (compared to
HPRE_ENGINE_NUM =3D 2 in hisi_hpre), and enabling SR-IOV multiplies this ac=
ross
all VFs up to 1024 kthreads per ZIP controller, even when kernel crypto ZIP
is unused.

This pins kernel stacks and task_structs for idle workers, increases probe
and SR-IOV enable latency, and serializes synchronous crypto_engine_exit()
teardown over up to 64 engines per function on removal.

> diff --git a/drivers/crypto/hisilicon/zip/zip_crypto.c b/drivers/crypto/h=
isilicon/zip/zip_crypto.c
> index 70adde049b535..3f4b61cbc4a5d 100644
> --- a/drivers/crypto/hisilicon/zip/zip_crypto.c
> +++ b/drivers/crypto/hisilicon/zip/zip_crypto.c

[ ... ]

> @@ -333,70 +354,112 @@ static void hisi_zip_acomp_cb(struct hisi_qp *qp, =
void *data)
>  		err =3D -EIO;
>  	}
> =20
> -	hisi_acc_sg_buf_unmap(dev, acomp_req->dst, req->hw_dst, DMA_FROM_DEVICE=
);
> -	hisi_acc_sg_buf_unmap(dev, acomp_req->src, req->hw_src, DMA_TO_DEVICE);
> +	hisi_zip_unmap_req_buffers(req);
> =20
>  	acomp_req->dlen =3D ops->get_dstlen(sqe);
> +	hisi_zip_remove_req(req);
> =20
> -	if (acomp_req->base.complete)
> -		acomp_request_complete(acomp_req, err);
> -
> -	hisi_zip_remove_req(qp_ctx, req);
> +	local_bh_disable();
> +	crypto_finalize_acomp_request(qp_ctx->engine, acomp_req, err);
> +	local_bh_enable();
>  }

[Severity: Medium]
Does calling crypto_finalize_acomp_request() unconditionally here wake the
engine kthread on every unsaturated fast-path completion?

hisi_zip_do_acomp() submits normal requests directly to hardware without
entering qp_ctx->engine, yet crypto_finalize_request() always calls
kthread_queue_work(engine->kworker, &engine->pump_requests).  When the
kworker is idle, that wakes the thread and has it lock engine->queue_lock
only to find an empty queue and go back to sleep.

Because qm_poll_req_cb() invokes hisi_zip_acomp_cb() in a loop for every CQ=
E,
this turns normal unsaturated completions into repeated kthread wakeups and
cross-CPU lock traffic.  Completing fast-path requests directly with
acomp_request_complete() when the engine has no queued work avoids those
wakeups.

[ ... ]

> +static int hisi_zip_do_acomp(struct acomp_req *acomp_req, u8 alg_type)
>  {
>  	struct hisi_zip_ctx *ctx =3D crypto_tfm_ctx(acomp_req->base.tfm);
> -	struct hisi_zip_qp_ctx *qp_ctx =3D &ctx->qp_ctx[HZIP_QPC_DECOMP];
> -	struct hisi_zip_req *req;
> -	struct device *dev;
> +	struct hisi_zip_qp_ctx *qp_ctx =3D &ctx->qp_ctx[alg_type];
> +	struct hisi_zip_req *req =3D acomp_request_ctx(acomp_req);
>  	int ret;
> =20
> -	if (ctx->fallback)
> -		return hisi_zip_fallback_do_work(acomp_req, 1);
> +	if (unlikely(!acomp_req->src || !acomp_req->slen ||
> +		     !acomp_req->dst || !acomp_req->dlen))
> +		return -EINVAL;
> =20
> -	dev =3D &qp_ctx->qp->qm->pdev->dev;
> +	req->req =3D acomp_req;
> +	req->alg_type =3D alg_type;
> +	req->qp_ctx =3D qp_ctx;
> +	req->buf_ready =3D false;
> =20
> -	req =3D hisi_zip_create_req(qp_ctx, acomp_req);
> -	if (IS_ERR(req))
> -		return PTR_ERR(req);
> +	if (ctx->fallback)
> +		return hisi_zip_fallback_do_work(acomp_req,
> +						 req->alg_type =3D=3D HZIP_ALG_TYPE_DECOMP);
> =20
> -	ret =3D hisi_zip_do_work(qp_ctx, req);
> -	if (unlikely(ret !=3D -EINPROGRESS)) {
> -		dev_info_ratelimited(dev, "failed to do decompress (%d)!\n",
> -				     ret);
> -		hisi_zip_remove_req(qp_ctx, req);
> +	ret =3D hisi_zip_do_comp(req, false);
> +	if (ret !=3D -ENOSPC)
> +		return ret;
> +
> +	ret =3D crypto_transfer_acomp_request_to_engine(qp_ctx->engine, acomp_r=
eq);
> +	if (ret !=3D -EINPROGRESS && ret !=3D -EBUSY) {
> +		hisi_zip_release_req_resource(req);
> +		return ret;
>  	}
> =20
>  	return ret;
>  }

[Severity: High]
Can direct submission in hisi_zip_do_acomp() starve requests already queued
in qp_ctx->engine?

Every new request calls hisi_zip_do_comp(req, false) without checking wheth=
er
qp_ctx->engine->queue is non-empty.  On a single tfm, hisi_zip_create_req()
only reserves sq_depth / 64 req_ids for head =3D=3D true, so incoming fast-=
path
callers can take 63/64 of freed slots ahead of queued requests.

When multiple tfms share a hardware QP via find_shareable_qp(), each tfm has
its own req_bitmap, so reserving req_ids in one tfm does not reserve hardwa=
re
SQ slots against another tfm.  Under sustained load, fast-path callers on
other tfms can steal every freed SQ slot before the engine kworker runs,
starving parked requests indefinitely.

Checking whether the engine already has queued requests before attempting
direct submission would preserve ordering and prevent starvation.

[ ... ]

> +int hisi_zip_alloc_crypto_engine(struct hisi_qm *qm)
> +{
> +	struct hisi_zip *hisi_zip =3D container_of(qm, struct hisi_zip, qm);
> +	u32 engine_num =3D min_t(u32, qm->qp_num, HZIP_MAX_CRYPTO_ENGINE);
> +	struct device *dev =3D &qm->pdev->dev;
> +	int ret;
> +	u32 i;
> +
> +	/*
> +	 * The engines are needed only when the hardware algs will be
> +	 * registered; keep this in sync with hisi_qm_alg_register().
> +	 */
> +	if (!hisi_qm_supports_hw_algs(qm) || qm->qp_num < HZIP_CTX_Q_NUM_DEF)
> +		return 0;
> +
> +	for (i =3D 0; i < engine_num; i++) {
> +		hisi_zip->engine[i] =3D crypto_engine_alloc_init_and_set(
> +			    dev, true, false, qm->qp_array[0].sq_depth);

[Severity: High]
Does passing retry_support =3D true here make each saturated engine kworker
busy-spin at 100% CPU while the hardware SQ is full?

When hisi_zip_do_one_request() returns -ENOSPC, crypto_pump_requests()
requeues the request at the head and immediately calls kthread_queue_work()
again without waiting for a hardware completion:

crypto/crypto_engine.c:crypto_pump_requests() {
    ...
		crypto_enqueue_request_head(&engine->queue, async_req);

		kthread_queue_work(engine->kworker, &engine->pump_requests);
		goto out;
    ...
}

Each spin iteration rebuilds the SQE, contends on qp->qp_lock in
hisi_qp_send(), and increments dfx->send_busy_cnt, bouncing the device-wide
hisi_zip_dfx cacheline shared with send_cnt and recv_cnt across all QPs.
qm_poll_req_cb() also invokes qp->req_cb() before
atomic_dec(&qp->qp_status.used), so even a completion-triggered wakeup can
race into -EBUSY/-ENOSPC and enter this spin loop.

> diff --git a/drivers/crypto/hisilicon/zip/zip_main.c b/drivers/crypto/his=
ilicon/zip/zip_main.c
> index 10091ad4a6a8d..af0e3712a4ab7 100644
> --- a/drivers/crypto/hisilicon/zip/zip_main.c
> +++ b/drivers/crypto/hisilicon/zip/zip_main.c

[ ... ]

> @@ -1595,9 +1604,9 @@ static void hisi_zip_remove(struct pci_dev *pdev)
>  	struct hisi_qm *qm =3D pci_get_drvdata(pdev);
> =20
>  	hisi_qm_pm_uninit(qm);
> +	hisi_qm_del_list(qm, &zip_devices);
>  	hisi_qm_wait_task_finish(qm, &zip_devices);
>  	hisi_qm_alg_unregister(qm, &zip_devices, HZIP_CTX_Q_NUM_DEF);
> -	hisi_qm_del_list(qm, &zip_devices);

[Severity: High]
Can removing a VF from zip_devices before hisi_qm_wait_task_finish() hide an
active VF from PF reset and SR-IOV disable?

On HW V1/V2 (without QM_SUPPORT_MB_COMMAND), qm_vf_reset_prepare() and
qm_vf_reset_done() discover child VFs solely by walking zip_devices.list.
If a PF RAS reset or FLR runs while a VF with active QPs is waiting in
hisi_zip_remove() (or in the matching hisi_zip_probe() error paths):

CPU0 (VF remove)                 CPU1 (PF reset on HW V1/V2)
hisi_zip_remove(vf_pdev)
  hisi_qm_del_list(vf_qm, ...)
  hisi_qm_wait_task_finish(...)
    loops on qm_frozen(vf_qm)
                                 qm_controller_reset() / FLR
                                   qm_vf_reset_prepare()
                                     walks zip_devices.list (vf_qm gone)
                                   qm_soft_reset()  <-- VF still active
                                   qm_vf_reset_done()
                                     walks zip_devices.list (vf_qm gone)
    in-flight reqs never finish  <-- hangs forever

Because vf_qm is skipped, the PF resets the controller while VF DMA is still
active and never calls hisi_qm_stop(), qp_stop_fail_cb(), or qm_restart() on
the VF.  In-flight requests never complete, qp_in_used never drops to 0, and
hisi_zip_remove() hangs forever holding device_lock(&vf_pdev->dev).

Concurrent hisi_qm_sriov_disable() also walks zip_devices.list in
qm_try_frozen_vfs(), so it misses the busy VF instead of returning -EBUSY a=
nd
blocks inside pci_disable_sriov().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208141644.4339=
87-1-huangchenghai2@huawei.com?part=3D6
