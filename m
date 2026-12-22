Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921806;
	b=j5L3J51dMlQyPkR1dv3khRW5ulNT/hZ+9X71KrUh73sYg20tPzp08GMw3xk5xY+S8XyG
	 Zj/y4wfpxUBreh2mbt6haMNcH0IDswrWFBBVOxX1SEcJgz/tkvZXKt0QO+lCg8aFmaPZJ
	 jXuBTDbe2LOBll9Wdtv496qnDQns/I7gT3P8oaS6FUa8IYi/diGB2OdOQ/eCCrLUMkDke
	 9MmE85QaT4M+JEAG2FlhoDfqlYVQqqSqHpgvVOdg6e238JjbYPpFJIpjdkMOpSZaQXf4y
	 0yvuCdExVkXjupR+RizOOqx/EHM9w+EfhJjKO2Gul4xzfuVqn6lKAN8GpI9Hy50B3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WJVB5VhmtfmK4mWyPU6R0UnQgzfD/6phFj6Z3jqKYMg=;
	b=xedxrESj0rkQVa3Mv2tmMnMMQxw34Jrw3fSIs/VOiWVcIFTmYwraJctcnjuuOFWu0QgD
	 sedd9vnkP+PN4lsKLzvCY9niudy17hyBYM3W28z82xgXLqP7ihPtAh9rV++2lM5i+x4Ws
	 RuCH/iqOGd4lss34uDxMUInKpB44V62g7rlYTwXAxCRC1+Ot1J3uFhfqrJ/4I3qztA5/a
	 F0P/M3WTjJ8Buftq8YWE7MuVLhvChrnScr5y4mzxuvCWC9l7YX1TTkBJeB0DXLkJFJz6P
	 xOAE0cQkSVS7yjVnwWGd4ZhaiXaU74lA6sWOhRADKD5mV0ljqJRzmg5XDeIDgXaNBPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/AoETDV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DE9606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/AoETDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1ADC1F000DB;
	Tue, 22 Dec 2026 06:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921806;
	bh=WJVB5VhmtfmK4mWyPU6R0UnQgzfD/6phFj6Z3jqKYMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q/AoETDVaTp6rziy7H8sltUA8jcKHdI6Aw8HlZtKvrmuvjZs7I/xNzMsKruQOPpee
	 lilIm+nnI1pI5JUVAbW8N/vOZQMRusCMc8PZfkmmatBI3B+gQ1/dSJeLS0wyf+PLNH
	 J2eyeAZWUZyqieqP/vG+bAqI5+RgZsZfbnVwzTh84XYNyY+4cge/CoVOiRKnlNyjUG
	 kt+UMLfqFp/YQjF/iBe2BzP1efO6yavsJm0Mmt9qctj/I1mZoFGe3wHNPJI5XXXUlQ
	 UYPP91QVKpbuykiAbehmmEVzIsD7cORwiO4PLrIrkCVbAOdkNLp7s6dUvFBCFrLKwD
	 MgWEh1inMzCgQ==
Message-ID: <sashiko-outbox-283880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/10] crypto: acomp - Add trivial segmentation
 wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-9-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-9-kanchanapsridhar2026@gmail.com>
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
Date: Tue, 22 Dec 2026 06:43:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
  -ENOSYS check
- [Low] crypto: acomp: unreachable unit_size check in
  crypto_acomp_compress()
- [Low] crypto: acomp: missing header docs for unit_size dst sg->length
  contract
--

commit 390048f460d23ec1d6fa681163e19fabad09e563
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Add trivial segmentation wrapper

This commit adds a single-segment wrapper in crypto_acomp_compress() so
existing compression algorithms without native segmentation support can
accept a single-unit req->unit_size request and report the output length
or errno via req->dst->length.  It also marks the fast-path helpers
__always_inline and adds a unit_size check in crypto_acomp_decompress().

> diff --git a/crypto/acompress.c b/crypto/acompress.c
> index c8b4b8589769e..738e7fcdc955e 100644
> --- a/crypto/acompress.c
> +++ b/crypto/acompress.c

[ ... ]

> @@ -269,20 +277,68 @@ static int acomp_do_req_chain(struct acomp_req *req=
, bool comp)

[ ... ]

> +static inline int crypto_acomp_init_dst_lengths(struct acomp_req *req)
> +{
> +	struct scatterlist *sg =3D req->dst;
> +	unsigned int rem =3D req->slen;
> +
> +	while (sg && rem) {
> +		sg->length =3D req->unit_size;
> +		rem -=3D min(rem, req->unit_size);
> +		sg =3D sg_next(sg);
> +	}
> +
> +	return unlikely(rem) ? -EINVAL : 0;
> +}
> +
>  int crypto_acomp_compress(struct acomp_req *req)
>  {
>  	struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);
> =20
> +	if (likely(req->unit_size && (req->unit_size =3D=3D req->slen) &&
> +		   acomp_request_issg(req) && req->dst &&
> +		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
> +		int err;
> +
> +		req->dst->length =3D req->unit_size;
> +		err =3D tfm->compress(req);
> +		req->dst->length =3D unlikely(err) ? err : req->dlen;
> +		return err;
> +	}

[Severity: Low]
Should the req->unit_size contract for req->dst be documented in the
kernel-doc for acomp_request_set_unit_size() and crypto_acomp_compress()
in include/crypto/acompress.h?

Unlike normal scatterlist APIs where sg->length is caller-owned,
crypto_acomp_compress() overwrites each destination sg->length with
req->unit_size on entry, writes req->dlen or a negative errno back on
completion, and rejects virtual or NULL destinations with -EINVAL.

The commit message notes these requirements, but callers reading only
include/crypto/acompress.h could pass undersized destination buffers or
misinterpret req->dst->length.

> +	if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req->dst)=
))
> +		return -EINVAL;
> +
>  	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
>  		return -EAGAIN;
> +
> +	if (req->unit_size && acomp_request_issg(req)) {
> +		int err =3D crypto_acomp_init_dst_lengths(req);
> +
> +		if (unlikely(err))
> +			return err;
> +
> +		if (crypto_acomp_req_seg(tfm))
> +			return tfm->compress(req);
> +
> +		if (unlikely(req->slen > req->unit_size))
> +			return -ENOSYS;
> +
> +		return acomp_do_req_chain(req, true);
> +	}
> +
> +	if (unlikely(req->unit_size && (req->slen > req->unit_size)))
> +		return -ENOSYS;

[Severity: Low]
Is the second req->unit_size check here unreachable?

The earlier check returns -EINVAL when req->unit_size is non-zero and
acomp_request_isvirt(req) is true, which is the exact negation of
acomp_request_issg(req).  That makes && acomp_request_issg(req) redundant,
and every path in that block returns, so req->unit_size is always zero here.

[ ... ]

> @@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
> =20
>  	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
>  		return -EAGAIN;
> +
>  	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> -		return crypto_acomp_reqtfm(req)->decompress(req);
> +		return tfm->decompress(req);
> +
> +	if (unlikely(req->unit_size))
> +		return -ENOSYS;
> +
>  	return acomp_do_req_chain(req, false);
>  }

[Severity: Medium]
Does the early return for crypto_acomp_req_virt(tfm) ||
acomp_request_issg(req) bypass the req->unit_size check below?

Segmented batch decompression uses scatterlists, so acomp_request_issg()
is true and multi-segment requests with req->dlen > req->unit_size on
algorithms without CRYPTO_ALG_REQ_SEG go straight to tfm->decompress() as
a single unsegmented stream instead of returning -ENOSYS.

Virtual-address requests with non-zero req->unit_size also behave
inconsistently, running on CRYPTO_ALG_REQ_VIRT algorithms while returning
-ENOSYS on others instead of -EINVAL.

Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE for async
decompression, so moving an unconditional check above the early return
would break zswap; either leave decomp.req->unit_size at 0 in zswap or
validate virtual buffers, crypto_acomp_req_seg(tfm), and req->dlen first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D8
