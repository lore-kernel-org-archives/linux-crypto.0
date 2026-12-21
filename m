Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856168;
	b=qLfrSAJe3zLAgnj3B15mMNXte3vuWh8yMqf4bHW2avawFTAxBRfVMOc0C/Z2FDJ7MTxY
	 fpEq93innzpGssvd8dxotFjWZ6FvFBsI4sGOVe270YGzaQvPHFmWEbum0nYUhb5vr5w7E
	 Oeuf5i9geZup/0j39JJ/oZeys6M/86Q+ZkCXPWqhqZrvDQ6uJ6WPo6FouoHje4l11pNZ2
	 o8faFM9ayFsggBo5JTQT75IUYu9Hf4y+cZ6nzhkmlMeh7/1Uea9pvF5kQmQzUT0WWWR84
	 w4mFN84ke52P845Re9Kw4VBwH6+Ggb8kTFE0Via4eabS0x+jFA2nTKt3LnjQ9xC0t8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WSy7Sv2AOxs6K8Q5i++Tp5zRexhuly3gQ9ZlH01KrPk=;
	b=3P1Itlf2w2iBBNwHedupzZXQmxSyQxSip0QcFmoImm2LXrwiuRfcrVnm1GJtZ1k5TL7j
	 ek2QgFkqAhqgy52lXeDm1RXKdRiTk3gWbg5wVRb73jQq8k/k+lbreOsgv6vhg/GUTJtNn
	 Si43Kbea343xCgZyMnO1usuup7EGEmOL37Szvg3FBVXzgJZPtf5i9WyAgA142Frk/IWnB
	 /cN2MnLPyjDv2DT8Fpdlr/cw8a2DzdYtKFFAT39q5k9UA+ZHVKDMpcuPbRat3RX2R7lET
	 1SFL2hXtJlZ0BqccMK5doD3iBpr80y1awlgi3qooCwSCzLNAO4/8qQ4+Z66Bvn1uBng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMxUcYky;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81371606A336;
	Mon, 21 Dec 2026 12:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMxUcYky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E7B1F000DA;
	Mon, 21 Dec 2026 12:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856168;
	bh=WSy7Sv2AOxs6K8Q5i++Tp5zRexhuly3gQ9ZlH01KrPk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HMxUcYkyllRv5R/IvTM3BFqfIt/hJKmBCSXrzVdd+IWAE0ImtgT7nb2vYyzkKjyvL
	 2NznV22TTHZM+BH+4wYdcpkfH96RixbdyhenR005EGftu6VfZk+NNr5p2V1F+qw3Of
	 /REcJc00DPvNeDwZ4gFLt7Mlpqsksfhr+wGAWLN/a2E2Hvj1aIOBUC6N4JeJY9E6wO
	 4Ijtyg76sBxfija8X0/Sirj3EaNSS2Vmp1dROyzfRVj9gows/Q9oEBFhE24ee7gSLS
	 XcC8cPhcvyyPMMQW94qDxzgvDhlm9CBWj5SBRdw1wmiKWL4V2m+G+Q0D47zr5T+CDc
	 A/T2KW/5hy8cw==
Message-ID: <sashiko-outbox-281619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/9] crypto: qce: Bound hash input DMA to the current
 segment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Frank Li" <Frank.li@oss.nxp.com>, "Konrad
 Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Thara Gopinath" <thara.gopinath@linaro.org>, "Kuldeep
 Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-2-86b03b18ed33@oss.qualcomm.com>
References: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
 <20261221-codex-qce-dma-bounds-upstream-20261201-v4-2-86b03b18ed33@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 12:29:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: qce: unconditional sg_table alloc in
  qce_ahash_prepare_src()
--

commit b3665027832c49f1c6831939b1c1b6759d4f2c83
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Bound hash input DMA to the current segment

This commit keeps the active hash source and byte count in the request
context and clones the input scatterlist into a bounded table so DMA does
not transfer trailing buffered bytes beyond the programmed hash segment.

Link: https://lore.kernel.org/all/sashiko-outbox-242399@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-269755@kernel.org/

> diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
> index 1f929b8d7c5a8..4bad4d4cec7b1 100644
> --- a/drivers/crypto/qce/sha.c
> +++ b/drivers/crypto/qce/sha.c

[ ... ]

> @@ -31,6 +32,44 @@ static const u32 std_iv_sha256[SHA256_DIGEST_SIZE / si=
zeof(u32)] =3D {
>  	SHA256_H4, SHA256_H5, SHA256_H6, SHA256_H7
>  };
> =20
> +static int qce_ahash_prepare_src(struct ahash_request *req)
> +{
> +	struct qce_sha_reqctx *rctx =3D ahash_request_ctx_dma(req);
> +	struct scatterlist *sg;
> +	int ret;
> +
> +	rctx->src_nents =3D sg_nents_for_len(rctx->src, rctx->nbytes);
> +	if (rctx->src_nents <=3D 0)
> +		return rctx->src_nents ?: -EINVAL;
> +
> +	/* A queued request can be dispatched on another caller's stack. */
> +	ret =3D sg_alloc_table(&rctx->src_tbl, rctx->src_nents, GFP_ATOMIC);
> +	if (ret)
> +		return ret;
> +
> +	/* Exclude bytes buffered for a later hash submission. */
> +	sg =3D qce_sgtable_add(&rctx->src_tbl, rctx->src, rctx->nbytes);
> +	if (IS_ERR(sg)) {
> +		ret =3D PTR_ERR(sg);
> +		sg_free_table(&rctx->src_tbl);
> +		return ret;
> +	}
> +	sg_mark_end(sg);
> +	return 0;
> +}

[Severity: Medium]
Does qce_ahash_prepare_src() need to allocate rctx->src_tbl and copy
rctx->src unconditionally when the first rctx->src_nents entries already
sum to rctx->nbytes?

Every qce_ahash_final() submits a single-entry rctx->sg of exact length
rctx->nbytes, and qce_ahash_digest() has no buffered tail to trim.  This
adds a GFP_ATOMIC allocation, copy, and free to every hardware submission
and risks avoidable -ENOMEM failures on fragmented inputs under pressure.

Checking whether the first rctx->src_nents entries already total
rctx->nbytes and mapping rctx->src directly in that case would avoid the
allocation on exact-length submissions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-codex-qce-=
dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com?part=3D2
