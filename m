Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849382;
	b=C0VyLGDnD/rpdQbggaFpQv0877SxbGN8vQDKFUY1U0o6Wn19keuUUddXyX8K4ru1mv45
	 SrZm4jgOMZZyudz7x4GJ5TBAXD4I0NLNOMvnf7SVCAmQV4kHymOwAjWKG6wZtHT/4i+wM
	 d2gczi7kBqvW2yAkA5NEa0paxAIMOtXrL0ZyqxUaakpgh002J+x3e92eSodZQ6Nk+5Y8B
	 wco7bh3LV6RrL66CGFVwEJDaX5VVQfLas6ykf1fhWGApPcXif0ckKeewB6bYxqxBloIk3
	 iMlgvVJD3rG6Ao+jNut7HbegHIlk7ax9dqsY5frUnZm3fuW3phP2b1NafFbjPydQUrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ITvFIUulRb4IEuTZwr11wCYKCergEY5p+xCPTdfSJpQ=;
	b=xhKEUqpnunHEa4jNKf+sCT0G8pF8Bzb2OjR9nm/yE5olmgqrBa8ntA0EBurlw0/UqGIN
	 fj6fLvveMfuEUukp3t48WMtX7WqHJJmXR1ASsFBho1E55QiDQR4eYzYLMGzhpZxyQf9Nt
	 06ZG/f8UeKOsdaXUbDiyCLI0MjMjb2nePVnP8IXSs4R7DlS3UGO4ovPgfYM3r3Y7Pmra2
	 uI5QR305qhFhBgIJprAoHnLTRZW2rnuneqqYWUsnCFVRSjutRbzCMTm+jcaYYqoFLMb4n
	 aVpuvG2/j7qKWIoF7Cri9hdfnUhk+PDUuzXGrej39Cq/tT3mz7rZxZXqz4aOEElacxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cm3v9ERd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3DF606A31A;
	Wed,  9 Dec 2026 20:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cm3v9ERd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD441F0092B;
	Wed,  9 Dec 2026 20:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849381;
	bh=ITvFIUulRb4IEuTZwr11wCYKCergEY5p+xCPTdfSJpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cm3v9ERdTkKKX5Z8JSCq70T6llS5I0lbWSRX47r3jFeL3qjcHBzzCXNTLOCAdCsaO
	 oRJ39mOD2zT2wZ//vDAYQg5X4fYvXmnN+kPXJdCdYHU+FOkbdseQzP9f1B2+1167+/
	 ECin1Zxb3X0h9EgfxZoZ9+TsfLMu220UMN4Rhck6PqVtijNimqgA6eD1x+MbmmxENO
	 pjK3nH+aTm4dYZMfzy2P/nmnxNle8vz/bi2n6V+7pWPYqcXWzBzaCs9OYRkcqYodHB
	 H5Z/YS9G6myBZ3MhGsleX9xPN20TEp/uKkEweN30y8qDDxl0aJI4G0azYxbO61z80m
	 RW+TG+vwGP5Vg==
Message-ID: <sashiko-outbox-259665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/8] crypto: qce: Size CCM decrypt output DMA for the
 tag length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-7-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-7-0031e63a95bc@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 20:49:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: qce: unaligned ccmresult_buf DMA buffer corrupts shared
  cache line
--

commit 798197797884a402fb4bcf4facb984fc25b628f9
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Size CCM decrypt output DMA for the tag length

This commit sizes the CCM decrypt result buffer DMA descriptor to
ctx->authsize instead of QCE_BAM_BURST_SIZE and validates the mapped CCM
output scatterlist length before submitting DMA descriptors.

Link: https://lore.kernel.org/all/sashiko-outbox-242405@kernel.org/

> diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
> index a42e29750182a..ff7a83234140c 100644
> --- a/drivers/crypto/qce/aead.c
> +++ b/drivers/crypto/qce/aead.c
> @@ -92,9 +92,15 @@ static struct scatterlist *
>  qce_aead_prepare_ccm_result_buf(struct sg_table *tbl, struct aead_reques=
t *req)
>  {
>  	struct qce_aead_reqctx *rctx =3D aead_request_ctx_dma(req);
> +	struct qce_aead_ctx *ctx =3D crypto_aead_ctx(crypto_aead_reqtfm(req));
> +	unsigned int len =3D QCE_BAM_BURST_SIZE;
> +
> +	/* HPG 3.10/3.12: BAM decrypt replaces the tag with equal-sized zeroes.=
 */
> +	if (IS_DECRYPT(rctx->flags))
> +		len =3D ctx->authsize;
> =20
> -	sg_init_one(&rctx->result_sg, rctx->ccmresult_buf, QCE_BAM_BURST_SIZE);
> -	return qce_sgtable_add(tbl, &rctx->result_sg, QCE_BAM_BURST_SIZE);
> +	sg_init_one(&rctx->result_sg, rctx->ccmresult_buf, len);
> +	return qce_sgtable_add(tbl, &rctx->result_sg, len);
>  }

[Severity: High]
Can DMA to rctx->ccmresult_buf corrupt the CCM tag on non-coherent arm64
platforms?

In drivers/crypto/qce/aead.h, ccmresult_buf sits in the middle of struct
qce_aead_reqctx without CRYPTO_DMA_ALIGN alignment or trailing padding, so
it shares cache lines with adjacent fields such as rctx->src_view and
rctx->src_sg.

During in-place CCM encryption, qce_aead_async_req_handle() maps
rctx->dst_sg with dma_map_sg() and then writes rctx->src_view and
rctx->src_sg in the same cache line (added in commit "crypto: qce: Bound
AEAD input DMA to the programmed segment").

When qce_aead_done() unmaps rctx->dst_sg, the unaligned cache-line
invalidation cleans the dirty boundary line back to RAM, overwriting the
DMA-written authentication tag before it is copied to req->dst.

Aligning ccmresult_buf to CRYPTO_DMA_ALIGN with trailing cache-line
padding would isolate it from CPU-written fields in struct
qce_aead_reqctx.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-codex-qce-=
dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com?part=3D7
