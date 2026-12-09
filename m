Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798314;
	b=cfCL8KTU0XK4Rw8FGYXY04OOvvqv4qtLMNo2d/vX4jdQVKWjP6q+IamKJMfhPWYb/OIc
	 Wey2GMBJLnsGY7lZDi4qW3BUnxq9QBdKXHYKQskj6DEaIh7QjGBNg2qN3pIJuyskUpok7
	 SN0DzHcZBysxtJrSjv20sKucLMCVhqEmyFUXTJKtl71ogWsZSjUXVS/vj8tgTJs67Pt1y
	 0696r5l7bR8ZfsG5A3VqzgI9M/zKPthayWmOuEZdSKlQoz7KjZUzQIWXMv7NittK102ZN
	 zsFwtMp5iQMUZvx3VNLPHatH2cVrbZCPAGfnLRz7nli6N24FpgV8ribOci0BmwdoEsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7dQcfHaqxdDhfRDlv5Xw5AQcBZuCHbjOAaIk2HUvKY8=;
	b=EeQlFy9Ost/YxPj6xfG+XakGTTm5XQiR4abmJipi6WLBEKcsvU+Z8veD4+9qRtO1OFmH
	 n90iv5cLkYXaDrew6r2oIe68ZjQWXJARcrjWbKSTxjGmxlocGvr/SY//BqXbY185J+p4o
	 xgayE0K2piSn+KY0gzY562iOsNdkqgpl4WTyC29rmOPHCj5wdel2H/Z1vAjwZDmaCAsfD
	 aR0wLAp1q6/Kse0IXKBeCKENf+1WBGtFITNKRw4SEdfqXvFLKJYeQNoIZTbBIUf7xMP4d
	 +Uz77iJxmI50OITNqjAUjJqjXWU9T4RGSG4iIZ5gY0SurYS/uv87kyL9AQY5ceBUXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkYCpSUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C64606A336
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 06:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkYCpSUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456801F00936;
	Wed,  9 Dec 2026 06:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798313;
	bh=7dQcfHaqxdDhfRDlv5Xw5AQcBZuCHbjOAaIk2HUvKY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YkYCpSUqt6cDzQ4qDdMW9g/mRNpFSrggKiCCMJzTIQDYWqO7c637Tb2Dof8N+fph6
	 9TmUTvKVeITvm3CEGntVahZP9I8DfRCZh2m1XVw+go5FOkwe5iM4jwoYeR1ns7EXb4
	 2M8rNPefk0zOE8PmHxVYX+Kb2gt20zIKVshYDW5rdCdgEfEb5mD+IXX9uSB125d/eW
	 Xo88A/SGs73TVqXSOk12mOHBIMSpap/0TpP5rA3GuKO0gJTy5FgO/cinubS18HKBkH
	 nfwBkSVx4y0KlC266RP9+C+r42WVr0dal6AppHoYO8rGDBg4/fgb7uE+SXSER4SyVu
	 +PTlZgBxkXlUQ==
Message-ID: <sashiko-outbox-258140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/8] crypto: acomp - Add trivial segmentation wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-4-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-4-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 09 Dec 2026 06:38:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: acomp: crypto_acomp_compress() skips dst->length
  update for virt src
- [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
  -ENOSYS check
--

commit 0d2cdba6462ec07ae9bdb6955f2dac522f1ea20c
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Add trivial segmentation wrapper

This commit adds a single-segment compression wrapper in
crypto_acomp_compress() that reports the compressed length or error via
req->dst->length, along with __always_inline annotations on its fast-path
helpers.

> diff --git a/crypto/acompress.c b/crypto/acompress.c
> index c8b4b8589769e..3a2bc42b42841 100644
> --- a/crypto/acompress.c
> +++ b/crypto/acompress.c

[ ... ]

> @@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)
>  {
>  	struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);
> =20
> +	if (likely(req->unit_size && (req->unit_size =3D=3D req->slen) &&
> +		   acomp_request_issg(req) &&
> +		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
> +		int err =3D tfm->compress(req);
> +
> +		req->dst->length =3D unlikely(err) ? err : req->dlen;
> +		return err;
> +	}
> +
> +	if (unlikely(req->unit_size && acomp_request_dst_isvirt(req)))
> +		return -EINVAL;
> +
>  	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
>  		return -EAGAIN;
> +
> +	if (req->unit_size && acomp_request_issg(req)) {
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
> +
>  	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> -		return crypto_acomp_reqtfm(req)->compress(req);
> +		return tfm->compress(req);
> +
>  	return acomp_do_req_chain(req, true);
>  }

[Severity: Medium]
Does this skip updating req->dst->length for a segmented request with a
virtual source and scatterlist destination?

Because only acomp_request_dst_isvirt(req) is rejected, a request with
CRYPTO_ACOMP_REQ_SRC_VIRT and req->unit_size !=3D 0 falls through to the
crypto_acomp_req_virt(tfm) return.  Software compressors only update
req->dlen, leaving req->dst->length stale and hiding compression errors.

The req->slen > req->unit_size check above also returns -ENOSYS without
checking crypto_acomp_req_seg(tfm).  Synchronous CRYPTO_ALG_REQ_VIRT
transforms leave tfm->fb NULL in crypto_acomp_init_tfm(), so non-DMA
virtual sources cannot simply be routed into acomp_do_req_chain().

Rejecting acomp_request_isvirt(req) when req->unit_size is set, or
updating req->dst->length on the crypto_acomp_req_virt(tfm) path, would
avoid this.

[ ... ]

> @@ -293,8 +328,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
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
Is the req->unit_size check here bypassed for all scatterlist requests
and all CRYPTO_ALG_REQ_VIRT algorithms?

Because crypto_acomp_req_virt(tfm) || acomp_request_issg(req) returns
first, a multi-segment SG decompression request (req->dlen >
req->unit_size) on a non-CRYPTO_ALG_REQ_SEG transform runs as a single
stream instead of returning -ENOSYS, corrupting the output.

Note that zswap_cpu_comp_prepare() sets unit_size =3D PAGE_SIZE on async
decomp requests via zswap_acomp_req_init(), so moving this check above
the early return would break async zswap decompression unless it also
checks !crypto_acomp_req_seg(tfm) and req->dlen > req->unit_size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D3
