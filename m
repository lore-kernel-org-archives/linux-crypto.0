Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410618;
	b=RtuFmOjVmgZ/cFtJH20ds28hzdl6MPOme+Ylsv/cpd/EEDAcjbzpWN5tSnnKMje7FafB
	 QLxL0DxxHPaNq9pAaW294RKTEfcW44i6bNy0FBe8S9UxdQvZYnKd8SR7t4skcedtLTwUr
	 g+7fi0f3krqrxrs7CSjHg6Q6lyR2jrh0jlzDlcLAt+7/AJLXF2ozCuy+dYL44MfHkF2Ay
	 unz8iCvYSwpgmOtPwQWmvzbVd7zsXLnQu2YTJqYYb4lRgAQhyjOjQw7q4o0dcqfyibtPu
	 iodM0z5Oq8bYjd6u3LDsV03UqmDiBASHQhvbZunwH6r1CdiCZ4hL5pak45C3LyF9KWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=svfbYpGp2AQSxbGa/GzRXm1IaxWFQoLhtDE2LaOdKts=;
	b=twRnuJyhdF9jp3zAQE8kwRIJNewgVuhWovPclztAwiSURujISiV7WayCDd/yrMbgpoVa
	 TBzpyr+DEjpk8v2P8LJzHIBozfSUy1vx2yArucKiNOMUVh+jaE+MrB3mhqodIRWVN/L6Q
	 Fx5UnXi/HGG7/L1LNJarrEQsJa0+Dge3/rvYO9CodMnxp+XpJVbd73LV1YjOzJUqW42Ju
	 ZiumFXYD1l3qz9hsW1StwUYFYprGQ3u1i/UV/Y+Bqn2jMkq1tPnC0DiTACXiT/LbJsE8L
	 Z2pN9+cVqET4xvdfVIdMBcKS7XDjPKHnnRWlA4G0ifazExzZSQo8j1K01W/6IEdt8pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8eHr606;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9BB606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8eHr606
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539501F00936;
	Wed, 16 Dec 2026 08:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410617;
	bh=svfbYpGp2AQSxbGa/GzRXm1IaxWFQoLhtDE2LaOdKts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T8eHr606/dpDI/W3NJF1oLb/iSs76pD+5DOotytwXF30KhDxxKoBIUWNfIBCcIjZE
	 tHAPpAgbQnIOoDb2iYcq6P9aP8kMc+S4QNjjc83NQyaYG7Qbtx4CQLfQ8awrTJNw5C
	 xXvVvN+DIh2QqknFDqb60Tv6pw2VvWL5AXhcLZqs4oa/ikNIgF2T0hJ0ZTSV5vBQXL
	 WT/HMaXBMlssQBrObHeMmyTBpM8YeXvXTuQZv1xv11em2poqdQ496HcltZLFhdFoPJ
	 kgbuAIpFnUvuY9BMcK2g3KC6T4GPgMEcgJWX9L8U6B4U09EQCx0G7mTrCJibbCnF4b
	 8Eeub0UNxaNvQ==
Message-ID: <sashiko-outbox-272551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/10] crypto: acomp - Define a unit_size in struct
 acomp_req to enable batching mm: zswap: Set the unit size for zswap to
 PAGE_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-7-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-7-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 16 Dec 2026 08:43:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: zswap: unaddressed maintainer objection to compression
  batching
- [Low] crypto: acomp - acomp_fbreq_on_stack_init() drops old->unit_size
  on fallback
--

commit 3fee7c0c43696b2bc58b4241a733277686c92b5d
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Define a unit_size in struct acomp_req to enable batching m=
m: zswap: Set the unit size for zswap to PAGE_SIZE

This commit adds a unit_size field to struct acomp_req along with an
acomp_request_set_unit_size() helper, zeroes unit_size in
acomp_request_set_callback(), and sets the unit size to PAGE_SIZE in
zswap_acomp_req_init().

> diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
> index 5d5358dfab734..6462fc46f4ec9 100644
> --- a/include/crypto/acompress.h
> +++ b/include/crypto/acompress.h

[ ... ]

> @@ -329,9 +331,56 @@ static inline void acomp_request_set_callback(struct=
 acomp_req *req,
>  {
>  	flgs &=3D ~CRYPTO_ACOMP_REQ_PRIVATE;
>  	flgs |=3D req->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
> +	req->unit_size =3D 0;
>  	crypto_request_set_callback(&req->base, flgs, cmpl, data);
>  }

[Severity: Low]
Does zeroing req->unit_size here cause acomp_fbreq_on_stack_init() to
drop old->unit_size on fallback requests?

acomp_fbreq_on_stack_init() in include/crypto/internal/acompress.h calls
acomp_request_set_callback() and copies private flags, src, dst, slen,
and dlen from old, but not old->unit_size.  Async decompression
fallbacks such as deflate_generic_decompress() already lose unit_size.

Once a CRYPTO_ALG_REQ_SEG driver uses ACOMP_FBREQ_ON_STACK() for
compression fallback, dropping unit_size will bypass the
req->slen > req->unit_size -ENOSYS check in crypto_acomp_compress() and
compress concatenated batch pages as a single stream.

Copying req->unit_size =3D old->unit_size in acomp_fbreq_on_stack_init()
would preserve it, matching acomp_request_clone().

[ ... ]

> diff --git a/mm/zswap.c b/mm/zswap.c
> index c2320d72bacf4..b456ff12cecf4 100644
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
Should zswap opt into acomp compression batching here without an in-tree
batching driver, a clear benchmark win, or zswap maintainer sign-off?

Across the series, mm/zswap.c is the only caller of
acomp_request_set_unit_size(), and no in-tree crypto driver sets
CRYPTO_ALG_REQ_SEG or batch_size > 1, so crypto_acomp_batch_size()
always returns 1.

Commit "mm: zswap: Batched zswap_compress() for storing large folios in
batches" still allocates four PAGE_SIZE per-CPU buffers for all
compressors.  Its Silesia numbers show sys time (-0.33%) and throughput
(+0.17%) within the 0.67-0.86% CoV, with +0.49% 4K folio latency.

Splitting out the standalone zswap store patches and deferring
compression batching until an in-tree batching driver demonstrates a
real-world win and zswap maintainers ack it would avoid adding unused
batching infrastructure to mm/zswap.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D6
