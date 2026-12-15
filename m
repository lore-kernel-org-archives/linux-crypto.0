Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297379;
	b=GZqDPdFI2Tn0D1H6qZCgQiL8mDE8hvHXtqhuXQrRcH7gErkpiPxmldYrOWnF5a+d+WXH
	 DCgOQVXYSGotSfr1yAKM9iDxmPR3M/dY1HdQ7OsWfOXBFGn4J/ZFMC0gX+6g8sWC3viyU
	 0HxeEWTMU4ksydX6FSBylrhBWKhA1TJrgm0R2bJkFpv8ztNys/iiiz7zguZJGnIMDA6VG
	 EkkDNGDiAek7W2nTQp5eUT6/dkQUmyAzdCNKB8tr1/GPU+eLsE9KQHFeUvafDHMoRTQz5
	 m/zwZvSdFu6hxKXbQRMJxsCY33eyPHHwlGsIPK4ZBXKvPMR0YhL09AZL6oJ3Ftuwwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W+Ot3dqli3eX/dRuLy6GYmkN9zQTW4xDCHYdNC3FkqA=;
	b=bFonje5oQ0K6VWW2noG2MdU1c0HvfBb5jVYQie5YebFs06/QR/Xdh3uGTHNPsvSr9fhe
	 YsQQsJQ1dxHl72ck+12qiuvhm4ccSWB9DcrpaH1EXvUmtWvQ2HCaXSiBJr2Q7cekOhuIY
	 DgvW39+SOFCsgP9NuaM+HMEhoL1O6mIHS04pgLVlMKN48vqMZNAPIgQ5zYjL1Qop3Y1Wn
	 iGyju/JfRA7fidDFFhvHcj9F+PHt6jbBnDXJicwpNOLufMt3sSfU2cgqEVArbXbyL0H79
	 MxdtoRWWj/2VoSvvrqLnuD2G+GWgvcHs/QeDdT3ASk3SYXlkDt9lyg7eWLASckYLN1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7V3CFtJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C401606A31F;
	Tue, 15 Dec 2026 01:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7V3CFtJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612411F00936;
	Tue, 15 Dec 2026 01:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297378;
	bh=W+Ot3dqli3eX/dRuLy6GYmkN9zQTW4xDCHYdNC3FkqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J7V3CFtJgAYGOpgpVHDnDtPZPV7xENCeYdcwuVIELaAAHECUt4iDlJTA/vRi6FWYC
	 vCuUU99yrUAYlcIDlaLuJgIQb1rBHEt3H414+pxdfWwwQaiJmmKvJdJ9gQSqQrICr8
	 Ye5C1d2IP0YgmkVCWUxe8eGbqMtivK81PvtUxewLEPUAXNOwSUszO3gLmxFOr9CiUQ
	 6106IEPujKyMABsE/OVJn9XNkr7HpNo9mCMrBvHP2k0lzC9k4sAtWZwU3KSTboYtBk
	 S/95VOkqe+N0eUekYPhytPdj5uDivKTZNcxeWVZD2PsX4GPa9CqJLCZvZFxuGmHtaU
	 lNQBIPYxidIlA==
Message-ID: <sashiko-outbox-269749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] crypto: qce: Bound AEAD input DMA to the
 programmed segment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-7-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-7-fba1486dbf2c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 01:16:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: qce: unconditional src_tbl allocation in
  qce_aead_prepare_src_buf()
--

commit aedd28b802292d527645bd4248e7d4dc9ad6650e
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Bound AEAD input DMA to the programmed segment

This commit bounds AEAD source scatterlists to the programmed input
length by copying separate source lists into rctx->src_tbl and building
a bounded prefix view via qce_dma_sg_prefix() for in-place requests.

Link: https://lore.kernel.org/all/sashiko-outbox-242400@kernel.org/

> diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
> index 4a724c3d45f3c..99c7a2ea68b98 100644
> --- a/drivers/crypto/qce/aead.c
> +++ b/drivers/crypto/qce/aead.c

[ ... ]

> @@ -291,11 +282,40 @@ qce_aead_ccm_prepare_buf_assoclen(struct aead_reque=
st *req)
>  	return ret;
>  }
> =20
> +static int qce_aead_prepare_src_buf(struct aead_request *req,
> +				    unsigned int len)
> +{
> +	struct qce_aead_reqctx *rctx =3D aead_request_ctx_dma(req);
> +	struct scatterlist *sg;
> +	gfp_t gfp;
> +	int ret;
> +
> +	rctx->src_nents =3D sg_nents_for_len(req->src, len);
> +	if (rctx->src_nents <=3D 0)
> +		return rctx->src_nents ?: -EINVAL;
> +
> +	gfp =3D (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
> +		GFP_KERNEL : GFP_ATOMIC;
> +	ret =3D sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
> +	if (ret)
> +		return ret;
> +
> +	/* The last entry may include tag space or unrelated trailing bytes. */
> +	sg =3D qce_sgtable_add(&rctx->src_tbl, req->src, len);
> +	if (IS_ERR(sg)) {
> +		ret =3D PTR_ERR(sg);
> +		sg_free_table(&rctx->src_tbl);
> +		return ret;
> +	}
> +	sg_mark_end(sg);
> +	rctx->src_sg =3D rctx->src_tbl.sgl;
> +
> +	return 0;
> +}

[Severity: Medium]
Does qce_aead_prepare_src_buf() need to allocate rctx->src_tbl when the
first src_nents entries of req->src already sum to len?

Previously, qce_aead_prepare_buf() (with diff_dst) and
qce_aead_ccm_prepare_buf() (zero-AAD decrypt) assigned rctx->src_sg =3D
req->src without allocating.  Unconditionally calling sg_alloc_table()
and qce_sgtable_add() adds a per-request allocation and copy on every
such request, using GFP_ATOMIC when CRYPTO_TFM_REQ_MAY_SLEEP is not set.

Checking whether the first src_nents entries of req->src total len and
borrowing req->src directly when they do, as qce_dma_sg_prefix() does on
the in-place path, would avoid the allocation when no truncation is
needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-codex-qce-=
dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com?part=3D7
