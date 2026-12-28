Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457020;
	b=A/xyQ7hJKB3GxzhKJxF5I0UNKPk0f3KJjVy5JK1FQaI6PPqbjbMKVmTi9GRzG13/1YWZ
	 nQyAgPWlKbDRNXMzomW3NMM/cO5rBtEL9dO/UBHsbiwVLdYwWYS5yyp5dLjQhN9/GmSBH
	 I6IOrZ2H0bYcSZVxf7GS6tiDYpzmyrSflgS8nATlxFjqNuVBfIoB33f1eOHqixPc+CR1g
	 3JTf5TTGKrjLQcUzzTzqtEGRCgN3Ja6bJq76Erg1mnzRjCZJ9/br+IY1myRS48IUfwaJg
	 DTOPLaHbgBsBdaR61eSBryjPwXn/03gq0dG65Z7CrUXRIq0MIfaIKnhnM+HGDZdJs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DCfagjMANbWWcEC7Qibf7SFYYcFinLpV+YsuWBJ4mzc=;
	b=d6pYpIWyXnYHs7+kjmi7ozFZuzwoB1rMHipahZZoXUO5aHO9Ik4xb4zz9za8TpgVhp2H
	 suT+ml8LT73VXwg6PnHWlFmWTVsxA3LOpGps2K4woeyrr2nAMkBgHaEaSujk0s6sGthge
	 kg4zfdu5yZcWT5pNn2zniYF5VlSY1H1TS/eY+v8agnizhLq6O1pSL09fRZIVlKXecp7l/
	 lmx/8bGBgk3qSm879mtUleS94SHRyn2mDRSApQK/MJMpgVhWDVOSkoBeE5+ImbhWXsNmw
	 HswiaabaZi8pY17bkFeTffLtcaZQCw10LK+Mm4EK6G+l9bNwuZSQwJp3N7eqS1EoHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPDLJaMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016AE606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPDLJaMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 463311F000DB;
	Mon, 28 Dec 2026 11:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457019;
	bh=DCfagjMANbWWcEC7Qibf7SFYYcFinLpV+YsuWBJ4mzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OPDLJaMB0UzhXzHa9EC7mDIelD2HXmBKZ1/RDMfmffEmtdRPoh0KofK8tWMZGDf+d
	 6C1VcQxR1znLD1Nk1IV6F0Vocnl5zMOpNvqCRKJfqZWudw4DnB71bK04NmjjklxQtS
	 LJ/u8uAovou1vL8isFfcEQVSVXObSXYhEpKBE7AFjpDack3qJqW3P73pqV42XB6gvH
	 sePPV0xs2EhLkgyZQWmKHjW2l+U61E6SqOnFguE7KWklTpRAT9H+sz/YNy4hq06pGI
	 Vlmz+GCFXjtiTj9i29E1SNylAK2bXVdM0+PPa1lDi/nPUfRGdR1PY/xyZETb3BpGsB
	 biN4AN0FjlC+A==
Message-ID: <sashiko-outbox-290302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/10] crypto: acomp - Add trivial segmentation
 wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261227112225.32140-9-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
 <20261227112225.32140-9-kanchanapsridhar2026@gmail.com>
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
Date: Mon, 28 Dec 2026 11:23:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
  -ENOSYS check
- [Low] crypto: acomp: unreachable unit_size check in
  crypto_acomp_compress()
--

commit 56369f2349d09d59ae45b41f1aba8469a04832c6
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Add trivial segmentation wrapper

This commit adds a single-segment wrapper in crypto_acomp_compress() so
callers can use the req->unit_size calling convention with existing
algorithms regardless of native segmentation support.  It also marks
hot-path helpers __always_inline and adds a req->unit_size guard in
crypto_acomp_decompress().

> diff --git a/crypto/acompress.c b/crypto/acompress.c
> index c8b4b8589769e..738e7fcdc955e 100644
> --- a/crypto/acompress.c
> +++ b/crypto/acompress.c

[ ... ]

>  int crypto_acomp_compress(struct acomp_req *req)
>  {
>  	struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);

[ ... ]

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
Can this final req->unit_size check ever be reached?

Because acomp_request_issg(req) is the exact negation of
acomp_request_isvirt(req), any request with a non-zero req->unit_size
that passes the -EINVAL check above is guaranteed to satisfy
acomp_request_issg(req) and enter the preceding if block, where every
branch returns.  That makes the acomp_request_issg(req) test in that
block redundant and leaves this second -ENOSYS check as dead code.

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
Does the early return here bypass the req->unit_size check for
scatterlist and CRYPTO_ALG_REQ_VIRT decompress requests?

Segmented batch decompression uses scatterlists, where
acomp_request_issg(req) is true, and software decompressors set
CRYPTO_ALG_REQ_VIRT.  Both take the early return and invoke
tfm->decompress(req) directly as a single unsegmented stream instead of
returning -ENOSYS.

Moving the req->unit_size check ahead of the tfm->decompress(req)
dispatch would enforce the intended contract consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227112225.3214=
0-1-kanchanapsridhar2026@gmail.com?part=3D8
