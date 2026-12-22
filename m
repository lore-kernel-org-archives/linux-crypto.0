Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921805;
	b=btLNJbyjpnFRoFNY+vHguLhVKrlwpclnKoLJh6Yeh0HOydKmwz9aZiDNIbPJrM661MRn
	 n9+74MVq9lXac/UfTFsKSghRMtYKw5UaXG4yBqRkpP06kVHk/Zbbtt6+J4dcHBT8LSPtq
	 utt8rma69FrXwn+JCJvSTfMu5HGMIIQgN9/3VRm1mBesA3ZNVomkMfHYNawNBYttoVCxL
	 OSrAOzXt/vUEhYXq01QuqWW7g1s3XBxEkziPG9rSf3NiRnOieGwuis3IEj5oiz4Fn0w3i
	 zUy+Y1rtEp0y8iAIHZTcTUQBP9t/fE7Tm5lIlIpB+7Lj4YTrOWO+ndXmM0Ul0l3FuIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Bw3D8w2SHwBVvqnBOd8A0rpQ8FJK1pOyzzAGeueUQ4=;
	b=jLR6F9VPgYqPCJ+y2HogqMUf41xWs0zaE1iiLYkVN7QtXRwcdZyoxvkrnrUmBuzWbiW2
	 QUETC72pbKu5B0H+rb0LaP5bDacB3HFOgDW64/myRigxGdHVSBPmhoteNtldzB7IarwFy
	 FfCRqc+mjIa97MBVAv8R6Tf4Yith/zdJ96WTNOmtionzNhEcdjRnTErX6Mvs3tZXYAvf8
	 IxB2EGMlMqs+yw/t8ya3Ndr0JlcON5siMbkip0hd1xiQ97MjWg364oUshXlnBFZH3rXaN
	 7TiiF+K3VcEuZMfujtIk5DatvAznljVcMByySIh3Jl2mxPRNI6OrXUR0oWjZIyH8CvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiYjStl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5223606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiYjStl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 981161F000D9;
	Tue, 22 Dec 2026 06:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921805;
	bh=3Bw3D8w2SHwBVvqnBOd8A0rpQ8FJK1pOyzzAGeueUQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hiYjStl8dVLQSSXh/3HcGi02DtWTh8tUFzP52zMUrC91awIDYSaNSCEoKGtW3FbQ/
	 yHVYm5w5zecVjeQDsO7e5HVmAOZyzwDlrLlM9Ajmkcn/zbNSfDW9ma2CocIlVLsztS
	 XCPGn3T7NsCvxM2xBzKasP//lyMDyBlgyFpoGVkqqQ50cxld2b8JVtem966hisenv9
	 gGIJqe7G/01UBzI+WwWsOTqjt0lS4F2gDg+BQsOEF0Uzw8OuC5l6fGEGsPE/jL22Lo
	 qXFlf/HbXe1hcENwTwqIGUam3giCiqREWXs5eekJ0OKOaPjnx/tOWSwidf51J942x8
	 ihQm2m7pcpyeQ==
Message-ID: <sashiko-outbox-283878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/10] crypto: acomp - Define a unit_size in struct
 acomp_req to enable batching mm: zswap: Set the unit size for zswap to
 PAGE_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-7-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-7-kanchanapsridhar2026@gmail.com>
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
Date: Tue, 22 Dec 2026 06:43:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zswap: unaddressed maintainer objection to compression
  batching
--

commit b0651676f23502b6a84622d90ac0e76717f49b26
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Define a unit_size in struct acomp_req to enable batching m=
m: zswap: Set the unit size for zswap to PAGE_SIZE

This commit adds a unit_size field to struct acomp_req, introduces
acomp_request_set_unit_size(), propagates unit_size in
acomp_fbreq_on_stack_init(), and sets the unit size to PAGE_SIZE for zswap
requests in zswap_acomp_req_init().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 69faa4dfa81d6..e84ef2739502a 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -857,6 +857,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_r=
eq *areq,
>  	crypto_init_wait(&areq->wait);
>  	zswap_set_acomp_req_callback(areq->req, &areq->wait);
> =20
> +	/*
> +	 * This should be called after acomp_request_set_callback(),
> +	 * which initializes req->unit_size to 0.
> +	 */
> +	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
> +
>  	mutex_init(&areq->mutex);
>  	return 0;
>  }

[Severity: Medium]
Should zswap opt into unit_size compression batching here while the zswap
maintainer objection to adding and bundling compression batching remains
unaddressed?

This series still bundles the crypto acomp batching plumbing and batched
compression changes with the standalone zswap store patches without any
Acked-by or Reviewed-by from the zswap maintainers.

Across the tree at the end of the series, mm/zswap.c is the only caller of
acomp_request_set_unit_size() and crypto_acomp_batch_size(), and no
in-tree crypto driver sets CRYPTO_ALG_REQ_SEG or batch_size > 1.

As a result, crypto_acomp_batch_size() always returns 1 in-tree, while
commit "mm: zswap: Batched zswap_compress() for storing large folios in
batches" unconditionally allocates ZSWAP_MAX_BATCH_SIZE (4) PAGE_SIZE
per-CPU destination buffers for all compressors.

Its benchmark numbers also compare only the full series against
mm-unstable without isolating the impact of the compression batching
patches, while noting a slight latency regression on order-0 folios.

Consider splitting the compression batching patches out of the standalone
zswap store series until an in-tree batching compressor and isolated
performance data are available, with zswap maintainer sign-off on the
mm/zswap.c changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D6
