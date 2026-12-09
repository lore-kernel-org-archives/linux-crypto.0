Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830270;
	b=OFt+Uen6vvCS9mhDKqnnOAClk9r/ds4UlDsx3XRY6i/2c2Ebd4nevoH3CU3jl50TDIbk
	 gi74vBGsIn4u2hDt4iioOAGP0WVk9BZU4gptYkFiGtPk2jD95koRSWhx2+pka/OVmABJ0
	 nCslIhScgr0w7o/l8KlL2zqBLPSMYtRJ9OaWz0o1yaEA9Ibw0SXmmxUD4hib7UzXnh7Vl
	 CGi7OHQzJk1LecBLrLIZJ2vc8tYC8BV0d3win0rLJmmwsz3LIWjQi2Uthov0UB4tOasLZ
	 kAuZYOk6auU3GXoTZbrwPrxt3oaSsmpcEDJ7Kpe9JjsI43zclJe15DGr/hh1uiUYgGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BvENUJA4XKBuOcr5ccDG8U80ItI0LLkFylFBB/ixtSU=;
	b=Q6XIXBkIY4tBo/MEW2k+2Ojll7q29bZ3aNrEDUPKOwYBU/Akm1PhDmT8ivdtyzB5IG6e
	 DZqnzSinfSXms3G3tWwSvtDdjSTRVZngsLzmPujs9YFJkRDtb0iE3psaKMbSZeoToD2O7
	 7sAJf8tOjI9Ub4WLOoZh5Sf/y7keht+KMPfkUDodR1WYnT9TPYqv0sDE6qzjZJ4y2wiJM
	 r1/+9EaTe5GwTNcYOGGALoRRAN7Z2pSEkhhip5MzGMnPKEDBGhHQgJ5ejzVAUdMMGFyWc
	 SIjSExW4Uj5C4guumJj+5zHrZjZuvj7t+s+XI8gG7WDKmDBI3XDLSYctUm0nMTniKwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UpSjn/P4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874B7606A336;
	Wed,  9 Dec 2026 15:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpSjn/P4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 373131F00A07;
	Wed,  9 Dec 2026 15:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830270;
	bh=BvENUJA4XKBuOcr5ccDG8U80ItI0LLkFylFBB/ixtSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UpSjn/P4xuQwUN1gvPqjwWGAmM6LCThcfu6gE56CCkywceY6whf5anqQmM0Y7l0sm
	 V/KZjarCJr89Bk58E9jNvWmFZqTwD8WIkhEcNsTspysIHZigsxVy6JCW3pQ9Loil0h
	 Po1FhBxGWtwn7SsPNATNkQQscT9ZVD/XZdyT9sDUCvuXeqSAFdHjxsxy45x5JFlHY+
	 PDna9Rzb9yDggtPDRXuDEXnC0ztBp26fap7Mfy2Tf6gfjELVTpJPuK2+BL+S/Q7VHP
	 FyAqFqOXTWOcSFIZWMffm2ImFyOejW0WC13VBnYeSnQJjymwRvX5jkxzFPVpw88iaB
	 lVwA3ffZUfqlg==
Message-ID: <sashiko-outbox-259052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 04/11] crypto: qce - Cancel work on device detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Vinod
 Koul" <vkoul@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Thara
 Gopinath" <thara.gopinath@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Udit Tiwari" <quic_utiwari@quicinc.com>, "Md
 Sadre Alam" <mdalam@qti.qualcomm.com>, "Dmitry Baryshkov" <lumag@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Stephan Gerhold" <stephan.gerhold@linaro.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Mukesh Kumar Savaliya" <mukesh.savaliya@oss.qualcomm.com>, "Kuldeep
 Singh" <kuldeep.singh@oss.qualcomm.com>, "Konrad Dybcio" <konradybcio@kernel.org>, "Peter
 Ujfalusi" <peter.ujfalusi@gmail.com>, "Michal Simek" <michal.simek@amd.com>, "Frank
 Li" <Frank.Li@kernel.org>, "Andy Gross" <agross@codeaurora.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-crypto@vger.kernel.org, brgl@kernel.org, "Bartosz
 Golaszewski" <bartosz.golaszewski@linaro.org>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-4-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-4-06fa78ed43f7@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 15:31:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: qce: qce_quiesce() abandons active and queued requests
  on detach
- [Medium] crypto: qce: qce_quiesce() resets active BAM pipes without
  quiescing engine
--

commit 0f950a1e925abf443e8afb6e567d0c389fb7e374
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

crypto: qce - Cancel work on device detach

This commit adds a devres action, qce_quiesce(), to disable done_work and
terminate the TX and RX DMA channels when the device is detached or probe
fails.

> diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
> index e35027093baa6..be697ff466b7d 100644
> --- a/drivers/crypto/qce/core.c
> +++ b/drivers/crypto/qce/core.c
> @@ -203,6 +203,19 @@ static int qce_check_version(struct qce_device *qce)
>  	return 0;
>  }
> =20
> +static void qce_quiesce(void *data)
> +{
> +	struct qce_device *qce =3D data;
> +
> +	/*
> +	 * Disable the work first so that DMA callbacks running until the
> +	 * channels are terminated can't queue it again.
> +	 */
> +	disable_work_sync(&qce->done_work);
> +	dmaengine_terminate_sync(qce->dma.txchan);
> +	dmaengine_terminate_sync(qce->dma.rxchan);
> +}

[Severity: High]
Can qce_quiesce() abandon qce->req and qce->queue, hanging waiters and
leaking per-request DMA and runtime PM state?

If the device is unbound while a request is in flight or queued, disabling
done_work prevents qce_req_done_work() from calling
crypto_request_complete() for qce->req and any entries in qce->queue,
hanging callers waiting in crypto_wait_req() forever.

Terminating an active DMA transfer also skips the DMA completion callbacks
and qce_async_request_done(), leaking the runtime PM reference acquired in
qce_handle_queue(), the dma_map_sg() mappings on qce->dma_dev, and the
allocated scatterlist tables.

While disable_work_sync() waits for a running qce_req_done_work(), it can
also dequeue and start another request via qce_handle_queue(qce, NULL)
just before the channels are terminated.

[Severity: Medium]
Does terminating the BAM DMA channels here reset active pipes while the
QCE engine is still running?

When a request is in flight on detach, bam_dma_terminate_all() resets
non-empty channels via bam_chan_init_hw() -> bam_reset_channel(), and
emptying desc_list then allows the subsequent devres bam_free_chan() to
reset and leave both pipes disabled.

bam_dma_terminate_all() documents that an attached hardware engine
accessing a disabled pipe causes a fatal BAM error.  qce_quiesce() also
terminates txchan (DMA_DEV_TO_MEM) before rxchan (DMA_MEM_TO_DEV),
opposite to qce_dma_terminate_all().

Since QCE has no software abort register, draining the active qce->req
before terminating the channels would avoid resetting active pipes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-qce-c=
md-descr-v25-0-06fa78ed43f7@oss.qualcomm.com?part=3D4
