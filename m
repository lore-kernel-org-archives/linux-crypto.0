Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742039;
	b=1FoJg9u+KWri4UQA+lJvD4WmgehLdXHWJdHS7Urhh/O60nKItFvxLIQiTLyCKkYUdrYd
	 yM6YUVM6pAlFbmVmtzWJnzg5wgckQEDPtVKfaZW9qtK9Sf1XHWjnkDvghOsJbpCjcmR4s
	 wC119ECSzs2qcmLT/L/BocnXLMvp9s1+B5pt68tBg1U25zkUKMxWuWI9e29SV6X/uG38c
	 U9eT2Qd2l3sb4mOLPV2QOCDDpblqu7N93QV4shBT+5dQ5eK6U8I+32uDmtrHmNorJ0KPm
	 fxq7mw+QRMyuiKQZ+KndBTJ3L9cW/rXZhXP/tC9SNyReL3AxupsshDTZVy5gPMwnlxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fPzhUhpjgdy/1qkM/VHqgzQeTTycYbS1GxoHLChFGCA=;
	b=zQNh/3ye38d6FXtBryT9JSGy2xw9IsOBU3P/sZ6xAM6FCc6UJrszR5jZ+gOviiykWkyS
	 ATYHgtIlfTcII9DNLoIB32PT8IKY7uie1c4bHRr9wnuV7fJ4GcwXQWucAxU0k8WbW6a3+
	 0fEWJEURxYtI/3Lf67vVGfASQxMLkca4UpstKZ/3PU6vPeQPBgAyc/rxu0ldzoKp3V5M3
	 Q6VcY0Cjv5eDCM+y+cClRgXrjMrgGPEvitDIwSZ5yk4bm8DjMantUyIgr40BtjLEcRxo3
	 Z1j+j8VPp5EJc9wD2pSNu6/lAjy3tvXiq2GNxCtWH3TVG1VMay81nuvftBxhXRpzc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMb3JEQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA352606A335
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 15:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMb3JEQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF6451F0092B;
	Tue,  8 Dec 2026 15:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742039;
	bh=fPzhUhpjgdy/1qkM/VHqgzQeTTycYbS1GxoHLChFGCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mMb3JEQGJAbipdtm4NmFbjOePPGzq1+KiwyE6ttp6w1KMqdIWGPsUPMFksUSelw3g
	 qICf8pafUDaM/B3btJ8wZD7e7nYwXZOVWU8R3PHyS31eWjkxwCD0TSYGe4Wq2F2xoO
	 gIpUIlRqpkrRUkbjk6v5zx/hzLWfSpfqqZOhvN/EnIC5H6dshjIB2PX5VXX0Zt+EX1
	 Lx8cOkMbQdUbwyMhBXQ0kotQz1iO9pURp3kqXVv8SBR/vOejfeR67l/DDfN7YQwlXS
	 qYeCsWpVjDgHtfQqnMUs++v/OxU8A1Qunhai4JzHPett8iiGmu2oRdcUyGAHfwvyfR
	 SJxpyHJxYAiSg==
Message-ID: <sashiko-outbox-256821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] crypto: hisilicon/hpre - use crypto engine
 framework
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chenghai Huang" <huangchenghai2@huawei.com>, herbert@gondor.apana.org.au, davem@davemloft.net
Cc: linux-crypto@vger.kernel.org, liulongfang@huawei.com, qianweili@huawei.com, wangzhou1@hisilicon.com, linwenkai6@hisilicon.com, jmhautbois@baylibre.com
In-Reply-To: <20261208141644.433987-6-huangchenghai2@huawei.com>
References: <20261208141644.433987-1-huangchenghai2@huawei.com>
 <20261208141644.433987-6-huangchenghai2@huawei.com>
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
Date: Tue, 08 Dec 2026 15:00:37 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] crypto: hisilicon/hpre: two shared retry engines cause spin and
  HOL blocking
- [High] crypto: hisilicon/hpre: premature hisi_qm_del_list() hides
  active VFs
- [Medium] crypto: hisilicon/hpre: unconditional 2-engine routing
  demotes fast path
- [Medium] crypto: hpre: qp_array UAF from late
  hpre_free_crypto_engine() teardown
--

commit 4ff84f84f76663ab6988c96032e180530732f86b
Author: Weili Qian <qianweili@huawei.com>

crypto: hisilicon/hpre - use crypto engine framework

This commit migrates the HPRE DH, RSA, and ECDH algorithms to the
crypto engine framework to support a software backlog queue for
CRYPTO_TFM_REQ_MAY_BACKLOG requests, while keeping a direct-send path
for non-backlog requests.

> diff --git a/drivers/crypto/hisilicon/hpre/hpre_crypto.c b/drivers/crypto=
/hisilicon/hpre/hpre_crypto.c
> index a4e48da463d6a..0e994df44bbdd 100644
> --- a/drivers/crypto/hisilicon/hpre/hpre_crypto.c
> +++ b/drivers/crypto/hisilicon/hpre/hpre_crypto.c

[ ... ]

> @@ -501,11 +519,16 @@ static int hpre_dh_compute_value(struct kpp_request=
 *req)
>  	else
>  		msg->dw0 =3D cpu_to_le32(le32_to_cpu(msg->dw0) | HPRE_ALG_DH);
> =20
> -	/* success */
> -	ret =3D hpre_send(ctx, msg);
> -	if (likely(!ret))
> -		return -EINPROGRESS;
> +	if (req->base.flags & CRYPTO_TFM_REQ_MAY_BACKLOG) {
> +		ret =3D crypto_transfer_kpp_request_to_engine(ctx->engine, req);
> +		if (ret =3D=3D -EINPROGRESS || ret =3D=3D -EBUSY)
> +			return ret;
> +		goto clear_all;
> +	}
> =20
> +	ret =3D hpre_alg_send_message(hpre_req, true);
> +	if (ret =3D=3D -EINPROGRESS)
> +		return ret;
>  clear_all:
>  	hpre_hw_data_clr_all(ctx, hpre_req, req->dst, req->src);

[Severity: Medium]
Does unconditionally routing every CRYPTO_TFM_REQ_MAY_BACKLOG request
through ctx->engine serialize the non-congested fast path across all QPs?

Standard in-kernel callers (such as drivers/nvme/common/auth.c and
security/keys/dh.c) set CRYPTO_TFM_REQ_MAY_BACKLOG.  Because
HPRE_ENGINE_NUM is 2 and hpre_ctx_init() assigns
hpre->engine[qp->qp_id % HPRE_ENGINE_NUM], up to 32 (default 64/2) to 512
independent QPs now contend on a single engine->queue_lock and serialize
submission through one kworker even when the hardware SQ is empty.  The
same pattern is used in hpre_rsa_enc(), hpre_rsa_dec(), and
hpre_ecdh_compute_value().

In addition, every completion in hpre_dh_cb(), hpre_rsa_cb(), and
hpre_ecdh_cb() calls crypto_finalize_*_request(), which unconditionally
wakes engine->kworker via kthread_queue_work() even when engine->queue is
empty.  Trying direct hisi_qp_send() first when not congested (as in
sec_alg_send_message_maybacklog() in drivers/crypto/hisilicon/sec2/) and
only queuing on contention would preserve the fast path.

[ ... ]

> +int hpre_alloc_crypto_engine(struct hisi_qm *qm)
> +{
> +	struct hpre *hpre =3D container_of(qm, struct hpre, qm);
> +	struct device *dev =3D &qm->pdev->dev;
> +	int ret;
> +	u32 i;
> +
> +	/*
> +	 * The engines are needed only when the hardware algs will be
> +	 * registered; keep this in sync with hisi_qm_alg_register().
> +	 */
> +	if (!hisi_qm_supports_hw_algs(qm))
> +		return 0;
> +
> +	for (i =3D 0; i < HPRE_ENGINE_NUM; i++) {
> +		hpre->engine[i] =3D crypto_engine_alloc_init_and_set(
> +			    dev, true, false, qm->qp_array[0].sq_depth);

[Severity: High]
Can multiplexing all QPs onto two retry_support=3Dtrue crypto engines cause
engine->kworker to busy-spin at 100% CPU and head-of-line block unrelated
QPs whenever a single QP fills up?

When any QP's hardware SQ is full (for example under concurrent
KEYCTL_DH_COMPUTE calls, which set CRYPTO_TFM_REQ_MAY_BACKLOG),
hpre_*_do_one_request() calls hpre_alg_send_message(hpre_req, false) and
returns -ENOSPC.  With retry_support enabled, crypto_pump_requests()
pushes that request back to the head of engine->queue and immediately
re-queues pump_requests on engine->kworker without waiting for a hardware
completion.

engine->kworker then spins at 100% CPU for the duration of
millisecond-scale asymmetric operations while incrementing
dfx[HPRE_SEND_BUSY_CNT].value on every iteration, thrashing the shared
64-byte cacheline that also holds HPRE_SEND_CNT and HPRE_RECV_CNT.
Because the saturated QP's request stays at the head of the shared FIFO,
all other idle QPs mapped to that engine (up to 31 by default, or 511 at
max pf_q_num) are stalled until it drains.

Allocating one engine per QP (or draining a per-QP backlog from the
completion callback, as in sec2) avoids both the busy-spin and cross-QP
head-of-line blocking.

> diff --git a/drivers/crypto/hisilicon/hpre/hpre_main.c b/drivers/crypto/h=
isilicon/hpre/hpre_main.c
> index fd3c34daceb7a..be4e1bd1286b4 100644
> --- a/drivers/crypto/hisilicon/hpre/hpre_main.c
> +++ b/drivers/crypto/hisilicon/hpre/hpre_main.c

[ ... ]

> @@ -1651,9 +1660,9 @@ static void hpre_remove(struct pci_dev *pdev)
>  	struct hisi_qm *qm =3D pci_get_drvdata(pdev);
> =20
>  	hisi_qm_pm_uninit(qm);
> +	hisi_qm_del_list(qm, &hpre_devices);
>  	hisi_qm_wait_task_finish(qm, &hpre_devices);
>  	hisi_qm_alg_unregister(qm, &hpre_devices, HPRE_CTX_Q_NUM_DEF);
> -	hisi_qm_del_list(qm, &hpre_devices);

[Severity: High]
Does moving hisi_qm_del_list() ahead of hisi_qm_wait_task_finish() hide an
active VF from PF reset and SR-IOV disable while its QPs are still
draining?

CPU0 (VF remove)                  CPU1 (PF RAS reset / FLR)
hpre_remove()
  hisi_qm_del_list(vf_qm, ...)
  hisi_qm_wait_task_finish()
    while (qm_frozen(vf_qm))
      /* qp_in_used > 0 */
                                  qm_vf_reset_prepare()
                                    /* vf_qm not on hpre_devices */
                                    /* skips pci_save_state / stop */
                                  <PF resets controller hardware>
                                  qm_vf_reset_done()
                                    /* skips pci_restore / restart */
    /* in-flight reqs never complete,
       qp_in_used never drops to 0 */  <-- deadlocks forever

On QM_HW_V2 (!QM_SUPPORT_MB_COMMAND), qm_vf_reset_prepare() and
qm_vf_reset_done() discover child VFs by iterating hpre_devices.  If a
busy VF is unlinked before hisi_qm_wait_task_finish() finishes, PF resets
the controller underneath the VF's live QPs without saving/restoring VF
PCI state or failing in-flight requests via qp_stop_fail_cb(), stranding
those requests and deadlocking hpre_remove().

On all QM versions, a concurrent hisi_qm_sriov_disable() also misses the
unlinked VF in qm_try_frozen_vfs(), fails to return -EBUSY, and blocks on
device_lock(&vf_pdev->dev) while holding pci_lock_rescan_remove().  The
err_with_add_list and err_with_alg_register unwind paths in hpre_probe()
have the same ordering.

>  	if (qm->fun_type =3D=3D QM_HW_PF && qm->vfs_num)
>  		hisi_qm_sriov_disable(pdev, true);
> =20
> @@ -1662,6 +1671,7 @@ static void hpre_remove(struct pci_dev *pdev)
> =20
>  	hpre_probe_uninit(qm);
>  	hisi_qm_uninit(qm);
> +	hpre_free_crypto_engine(qm);
>  }

[Severity: Medium]
Can calling hpre_free_crypto_engine() after hisi_qm_uninit() let
engine->kworker use-after-free qm->qp_array during hisi_qp_send()?

kworker                           CPU1
hisi_qp_send()
  spin_lock_bh(&qp->qp_lock)
  qm_db(...)
  /* delayed / preempted */
                                  <EQ irq / qm->wq>
                                    hpre_*_cb()
                                      crypto_finalize_*_request()
                                  hpre_*_exit_tfm()
                                    hisi_qm_free_qps() -> qp_in_used =3D 0
                                  hpre_remove()
                                    hisi_qm_wait_task_finish()
                                    hisi_qm_uninit()
                                      kfree(qm->qp_array)
  atomic_inc(&qp->qp_status.used)  <-- use-after-free
  qp_status->sq_tail =3D ...
  spin_unlock_bh(&qp->qp_lock)

hisi_qp_send() rings the doorbell before updating qp->qp_status and
releasing qp->qp_lock, and qm_stop_qp_nolock() neither takes qp->qp_lock
nor synchronizes with engine->kworker.  If the request completes and the
caller frees its tfm while kworker is delayed after qm_db(),
qm->qp_in_used drops to 0 and hisi_qm_uninit() frees qm->qp_array before
hpre_free_crypto_engine() calls crypto_engine_exit().  The
err_with_qm_init unwind path in hpre_probe() has the same inverted order.

Moving hpre_free_crypto_engine(qm) before hisi_qm_uninit(qm) (after
hisi_qm_stop()) ensures crypto_engine_exit() waits for engine->busy and
destroys engine->kworker before qm->qp_array is freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208141644.4339=
87-1-huangchenghai2@huawei.com?part=3D5
