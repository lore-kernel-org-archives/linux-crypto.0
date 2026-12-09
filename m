Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830592;
	b=AIBkH6my82OgrEYy3AS5xas/Xq347htvVxu26RE+VgKA06PM9iWpRgzqw3Qj2YTRJSYM
	 q5F+n50udp0xUAcQq2P1615qmEcrIYI3f/0jZ2BK5xVJ4JwM5fFpvMhfFsl1Bs+QkJDa3
	 0MNzGQipiczwbpDXLYdhdBNNiSeQ8lyV8ZQGl2X7rEQ6S0MhA+aOaqWuffwKsQwTmC/IF
	 ziFwHeBHGrXH51ivY7533VU73H68jaHHnDjxjay3ihabf0AnbAcKXRtLatxFaVE+hoFS5
	 BOjBkXp65eAXAFygjiJpUGd3wOp26IRhg+NEeLAzM/ZbscBQLDmcB+kiCLQC9y2NO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6BfVICX3WcsdqmN7KQLb2UlWPQpxFF9aLrHkjU/iDRQ=;
	b=RkMpe7Z+Q9qhiV1j8qQxdoKvP9TDNSIVTdNOHjfYFn+gJvo5zH8bYfKQ2Wy/F5uhfKoS
	 +Ad1Lvl2tKDq749Yzry0vwgd5y5HiAV+q5oYcWVEhIScPPjoHP8+4nrg+4b5v/UfkIAA+
	 cZhEVAeRifTAZG6LZQ4uJGldfyKxj6RcJoM8O7BQw6T368QHLJ46XcM/vhYCWbFdA69Ie
	 BFgxv5SPkUAKhc0tNSL4HK/VxZTTvBS3Gm1rZwcTahhBKASQ/qQs96dT7YIySR0tQy0Jt
	 aPoDU9SgTiemQ1a7dgnZnlzzHEQwIDypwN9sSnr5/s3XGpFPrFs+8no2OTsklNp4Dtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1N0cIrx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5649606A31D;
	Wed,  9 Dec 2026 15:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1N0cIrx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4708E1F00936;
	Wed,  9 Dec 2026 15:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830592;
	bh=6BfVICX3WcsdqmN7KQLb2UlWPQpxFF9aLrHkjU/iDRQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1N0cIrx9W4uYChi5w3bvqWzqIEM5ljDPLjqq+M123OdXcB1tj5lbWLZGi0eKfqFp
	 gBDiTdrnrQOnYYoXDC0i3nIsSXEjl6Uj5ZMHkXQYHY2FSO8vBjhggHC0EXNZ+9qiv/
	 GGi0l7OjaJayIr8oOKeC/ogoaNLauA4C3sJmX3nzlPuGIoq35A/vWuYExSzmP/ZHXQ
	 4DaBSoe/j5EfM99uPSb51yGi+1H8z1dpkDgHsHN1XxtN9ekkcfRhT5rppW9haEspdP
	 St1JnXmrbGzdgyGvukgVLdHMYa1+n4oLQxAFZX6Xqc3OW+XYbXw/y5jlpEUUMlzBH4
	 twYzYHJjEanEQ==
Message-ID: <sashiko-outbox-259063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 10/11] crypto: qce - Add BAM DMA support for crypto
 register I/O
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
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-10-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-10-06fa78ed43f7@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 15:36:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: qce: per-register SG fragmentation in
  qce_prep_dma_cmd_desc()
- [Medium] crypto: qce: DMA unmap leak and unsafe teardown of bam_txn in
  qce_quiesce()
--

commit 47d9c49efa24894340e0e9ab0d481144717b0403
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

crypto: qce - Add BAM DMA support for crypto register I/O

This commit switches QCE register writes from direct MMIO writes to BAM
DMA command descriptors, adjusting the request submission order in the
algorithm handlers accordingly.

> diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
> index e424986f6040f..f6a8584eaeffc 100644
> --- a/drivers/crypto/qce/dma.c
> +++ b/drivers/crypto/qce/dma.c

[ ... ]

> +static void qce_prep_dma_cmd_desc(struct qce_device *qce, struct qce_dma=
_data *dma,
> +				  unsigned int addr, u32 val)
> +{
> +	struct qce_bam_transaction *bam_txn =3D dma->bam_txn;
> +	struct bam_cmd_element *bam_ce_buf;
> +	int bam_ce_size, cnt, idx;
> +
> +	idx =3D bam_txn->bam_ce_idx;
> +	bam_ce_buf =3D &bam_txn->bam_ce[idx];
> +	bam_prep_ce(bam_ce_buf, addr, BAM_WRITE_COMMAND, val);
> +
> +	bam_ce_buf =3D &bam_txn->bam_ce[bam_txn->pre_bam_ce_idx];
> +	bam_txn->bam_ce_idx++;
> +	bam_ce_size =3D (bam_txn->bam_ce_idx - bam_txn->pre_bam_ce_idx) * sizeo=
f(*bam_ce_buf);
> +
> +	cnt =3D bam_txn->wr_sgl_cnt;
> +
> +	sg_set_buf(&bam_txn->wr_sgl[cnt], bam_ce_buf, bam_ce_size);
> +
> +	++bam_txn->wr_sgl_cnt;
> +	bam_txn->pre_bam_ce_idx =3D bam_txn->bam_ce_idx;
> +}

[Severity: High]
As reported by Eric Biggers on v24 [1], why does qce_prep_dma_cmd_desc()
emit a separate 16-byte scatterlist entry in bam_txn->wr_sgl[] for every
register write when the bam_cmd_element entries are already contiguous in
bam_txn->bam_ce[]?

On every crypto request (up to 83 writes for AEAD), iommu_dma_map_sg()
aligns each 16-byte entry to a full PAGE_SIZE IOVA granule without
coalescing, and bam_prep_slave_sg() queues a separate bam_desc_hw per
entry.  Each completion then unmaps and TLB-invalidates all those pages.

Since bam_txn->bam_ce is allocated once at probe in devm_qce_dma_request(),
a single contiguous command descriptor over a persistently mapped or
coherent buffer would avoid the per-request mapping overhead altogether.

This also leaves unused scaffolding: struct qce_desc_info (allocated
separately with devm_kzalloc(), with dir unused and dma_desc write-only),
pre_bam_ce_idx, and the unused qce parameter of qce_prep_dma_cmd_desc().

[ ... ]

>  int qce_dma_terminate_all(struct qce_dma_data *dma)
>  {
> -	int ret;
> +	struct qce_device *qce =3D container_of(dma, struct qce_device, dma);
> +	struct qce_bam_transaction *bam_txn =3D dma->bam_txn;
> +	int ret, ret_tx;
> =20
>  	ret =3D dmaengine_terminate_all(dma->rxchan);
> -	return ret ?: dmaengine_terminate_all(dma->txchan);
> +	ret_tx =3D dmaengine_terminate_all(dma->txchan);
> +
> +	dma_unmap_sg(qce->dma_dev, bam_txn->wr_sgl, bam_txn->wr_sgl_cnt, DMA_TO=
_DEVICE);
> +
> +	return ret ?: ret_tx;
>  }

[Severity: Medium]
Can detaching the auxiliary device while a request is in flight leak the
bam_txn->wr_sgl DMA mapping and free DMA-mapped memory?

qce_submit_cmd_desc() maps bam_txn->wr_sgl onto the persistent parent
device qce->dma_dev, and only qce_dma_terminate_all() unmaps it.  On
detach, qce_quiesce() terminates both channels directly, so the completion
callback never runs and devres frees dma->bam_txn while still mapped.

In addition, drivers/dma/qcom/bam_dma.c does not implement
device_synchronize, so dmaengine_terminate_sync() in qce_quiesce() does not
wait for an already-running completion callback:

CPU0 (detach)                     CPU1 (vchan_complete)
qce_quiesce()
  dmaengine_terminate_sync(...)
  /* no bam_dma synchronize */
                                  qce_skcipher_done()
                                    qce_dma_terminate_all()
devres_release_all()
  kfree(dma->bam_txn)
                                      bam_txn->wr_sgl  <-- use-after-free

qce_dma_terminate_all() also calls dma_unmap_sg() unconditionally without
tracking whether wr_sgl is mapped or clearing wr_sgl_cnt, which risks a
double or invalid unmap if called while idle.

[1] https://lore.kernel.org/r/20260723172728.GA93534@quark

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-qce-c=
md-descr-v25-0-06fa78ed43f7@oss.qualcomm.com?part=3D10
