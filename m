Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856599;
	b=tjfUV9DRRZnzfDH0OlNgJxzr1qu/BgD4mJAnSKe2FQeG/0PbP93G1fkPo/99v85FWIa9
	 NRXkmig6zzWEtc2K4XRWSI9aI8itpvctpvp1auDHN/O3yRSbOgOIxJsTSviJK2hxbpmuW
	 dk4rd+L6jre66sdCKqNZPHOmZRTpjYKy0lB4RYk0bQ7udrjsTWOrk7nw7hyBPhW8iumSE
	 39NmFllK1pQvqroPVLjh9X6L9eYzUS6NnPO/o8rNQNtOBShXUXjil7DiHkbDkrIkZV5/i
	 yy8Gn1gwnxUbz0r7PEOIEROlnihcEjRsdNbc+cpoT26ApdIKExN9xn2COPYkel2RiPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O3t4PenOtNAqoWONzpHnOQ/1g6g40lcOsdCa58E9dpg=;
	b=jPFaENkxxhj7gSWbLl7D231krQQAzOy0SSYxyAxkt3SuN22F6rUSFxpMItWyZjMpWq1I
	 zT8LnrBalIiMw0rvsrAGDE6v+9mItrrsKBvOUTJiX2S90jazjTWuW/wB1TFD45NTpB4NR
	 QtDYAXWwfY3QJ0s4gzgPN6bXP4pnq8epkx4a6Gxnkb+i0OUZxjmQmfh0JZMITq2Wrv4m6
	 zyz+Dpm9IVGqVeaSKkP4rWliJUU+Dr9QnAR4Fs5MEF57fcIlGzqHB5GnQap0nceLNkfOT
	 Xag3XEqXeP+K+M2E1Ap7NcCOroezxnzAFraLPZvEi0FnoAiZVnA0F+qIFComcDyfPyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHxNsBRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE60F606A31A;
	Mon, 21 Dec 2026 12:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHxNsBRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7951F000D9;
	Mon, 21 Dec 2026 12:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856599;
	bh=O3t4PenOtNAqoWONzpHnOQ/1g6g40lcOsdCa58E9dpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MHxNsBRwAG8phJbZF7XoIlAoZMqgKcltTmqubGtiLMQcOav9zKmBBL3jQgPiCXC4a
	 uwPbMRFCxiRaXe1sQMaqjfuQrA0V9SWoBOy50Sjv5rklOW2hED8lCDmZE46f00T19P
	 x8hJhvFzZNK1MT94igIEYZTusgFx50Zv7u6i2H9YrZvXiSCGP46EjG27hwRhjkLQ8w
	 pbaS82opvl+Pamfb0r4LMd0H0VuIN0C4Ms6zLAYfFjfUxKdDftdPKKs50dfb/eWQT8
	 0KAAG9k7eLY7VWCld8KNQfuQVBSXITUVszqJaICqNjOiJFyxWMUKHsJnlqSuBaV6Pg
	 zLxt8b4IjYbmA==
Message-ID: <sashiko-outbox-281629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 9/9] crypto: qce: Bound skcipher input DMA to
 cryptlen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Frank Li" <Frank.li@oss.nxp.com>, "Konrad
 Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Thara Gopinath" <thara.gopinath@linaro.org>, "Kuldeep
 Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-9-86b03b18ed33@oss.qualcomm.com>
References: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
 <20261221-codex-qce-dma-bounds-upstream-20261201-v4-9-86b03b18ed33@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 12:36:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: qce: unconditional src_tbl alloc in
  qce_skcipher_prepare_src()
--

commit 94a207434af16eb98d1022a123688dd0e9004f02
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Bound skcipher input DMA to cryptlen

This commit bounds skcipher input DMA transfers to req->cryptlen by
allocating a bounded source scatterlist table for separate-buffer requests
and using a mapped prefix view for in-place requests.  It also switches
temporary scatterlist allocations to GFP_ATOMIC and terminates prepared DMA
transfers on submission failure.

Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

> diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
> index 14c56f082a0db..4bc740e1374f9 100644
> --- a/drivers/crypto/qce/skcipher.c
> +++ b/drivers/crypto/qce/skcipher.c
> @@ -25,6 +25,39 @@ MODULE_PARM_DESC(aes_sw_max_len,
> =20
>  static LIST_HEAD(skcipher_algs);
> =20
> +static int qce_skcipher_prepare_src(struct skcipher_request *req)
> +{
> +	struct qce_cipher_reqctx *rctx =3D skcipher_request_ctx(req);
> +	struct scatterlist *sg;
> +	int ret;
> +
> +	ret =3D sg_alloc_table(&rctx->src_tbl, rctx->src_nents, GFP_ATOMIC);
> +	if (ret)
> +		return ret;
> +	sg =3D qce_sgtable_add(&rctx->src_tbl, req->src, req->cryptlen);
> +	if (IS_ERR(sg)) {
> +		ret =3D PTR_ERR(sg);
> +		sg_free_table(&rctx->src_tbl);
> +		return ret;
> +	}
> +	sg_mark_end(sg);
> +	rctx->src_sg =3D rctx->src_tbl.sgl;
> +	return 0;
> +}

[Severity: Medium]
Does qce_skcipher_prepare_src() need to allocate rctx->src_tbl when the
first rctx->src_nents entries of req->src already total req->cryptlen?

Previously, separate-buffer requests mapped req->src directly without a
temporary source table.  Always calling sg_alloc_table() with GFP_ATOMIC
doubles the per-request slab allocations alongside dst_tbl and adds an
avoidable -ENOMEM failure under memory pressure in the exact-length case.

Checking whether the counted entries sum to req->cryptlen and borrowing
req->src directly, as qce_aead_prepare_src_buf() in
drivers/crypto/qce/aead.c does, would avoid the allocation while leaving
rctx->src_tbl empty for sg_free_table().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-codex-qce-=
dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com?part=3D9
