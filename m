Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410619;
	b=TIUwtCnojs+TofVx3MPCteJHNnOrQdpDR9hNZUi3ZPbXOhTuMGzBV7KhCZJ8KKPNxsPC
	 2jmxwJCYYF6tsaeXENFinlVSD7f0Y24qtIL98fRMtOnOpyfKF5GxsoPCvE+xhOsPHl6x5
	 8yfMzy3YE+Pzn12dhYU+cnUlSlItdmOnMpU4XlEv8qIJp2igv1PBgdEBNf5drQimiBndE
	 Lx1CmawrdUZL/3EfdbwStQoqrDjInHjgWWzKwM7N771M1fatv1HMD6hITe2lckbnT4NY+
	 5Ytm2kRRnzf4fuSlA/wCaNIr3u1UZNBxMHcNtRdxlGGjkOq0HJ+j5ezEszX752Dho4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410619;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n9KQQoXBv6kleE8MCpYDkcF2SN7ngLxa6VFDChZhVUo=;
	b=c3nLVg56IQN4Esq0w0ECNvTbrtBJLhKL51FSDccp1LX9vq6kIrP00CjepHJZ6y/0ABTk
	 mu8qLp1YTMcpvybqM0N3hAh/2J1quCo06QAT9tfQo4boZGgPGEZMXI9qkc3fLiX5ssdMs
	 sAeUC2F5sqjmffl4rYDtwHFyJkeb5ve0oD6vuVGmQjLuKlnCwQzFBJGjiarMRedeU2KJw
	 mVjc5LYhyr/2e+11jTBhX38Iw1nkRKh2ls0Gihf+DibvmkSYkkT7LOvVab7yvl0vk9pdn
	 +YgnXMx2buAv7Wq6grdfKPd8tC+kRDWQ2cNvitUMcQne1MN3W8c006y7F8adNxlMbKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HU+/JIay";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E27606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU+/JIay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A0E1F01562;
	Wed, 16 Dec 2026 08:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410618;
	bh=n9KQQoXBv6kleE8MCpYDkcF2SN7ngLxa6VFDChZhVUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HU+/JIayugRJIXCcQm5kI10AeqfOV+55ZQp5djzAx3HErGB2DUZfGyqeuSSJppfnP
	 NwYMcJaKZh6brG7dFSlJgOn3rh9ZuQH417U1OGkyUGpDWJi3MZlyh9SvFCS+gO410A
	 VT2udNX0dE/vtYKEP1AohBOU/IWulYGmltOpqgEcwC+K94aYgTluWQ/TmM4uzB0y5j
	 lxC6LF9G/jQJbwgkzUX/LoDMYOCvg2Be3NSflEio176T+N5sNaiinSNL2F8sNF+NyR
	 HO3OtrUdlCCYOPQRBvedKVaQgCOULQRBhpsKXVi5HGEDXMqZgeeTJML3IboE7riI3O
	 Xvg+kACRc4VRA==
Message-ID: <sashiko-outbox-272553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/10] crypto: acomp - Add trivial segmentation
 wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-9-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-9-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 16 Dec 2026 08:43:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
  -ENOSYS check
- [Low] crypto: acomp: unreachable unit_size check in
  crypto_acomp_compress()
--

commit 2b30fa9a0bdf87b494e6352d867b6ffb81e41e06
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Add trivial segmentation wrapper

This commit adds a single-segment compression wrapper to crypto_acomp so
existing algorithms can handle unit_size requests and return the compressed
length or error via req->dst->length, and marks the hot-path helpers
__always_inline.

> diff --git a/crypto/acompress.c b/crypto/acompress.c
> index c8b4b8589769e..48826c4f7e182 100644
> --- a/crypto/acompress.c
> +++ b/crypto/acompress.c

[ ... ]

> @@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)

[ ... ]

> +	if (unlikely(req->unit_size && acomp_request_isvirt(req)))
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

[Severity: Low]
Can the second req->slen > req->unit_size check ever be reached?

acomp_request_issg() is the boolean complement of acomp_request_isvirt(), so
after the -EINVAL check passes, any non-zero req->unit_size always enters
the preceding block and returns.  That makes the acomp_request_issg() check
there redundant and the following -ENOSYS check dead code.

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

[Severity: Medium]
Does the early return for crypto_acomp_req_virt() and acomp_request_issg()
bypass the req->unit_size check?

Segmented decompression uses scatterlists, so a multi-segment request
(req->dlen > req->unit_size) on an algorithm without CRYPTO_ALG_REQ_SEG
silently runs through tfm->decompress() as a single unsegmented stream
instead of returning -ENOSYS.

Virtual-buffer requests with non-zero req->unit_size also silently execute
on CRYPTO_ALG_REQ_VIRT algorithms instead of returning -EINVAL as
crypto_acomp_compress() does.

Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE on async
decompression requests, so hoisting an unconditional -ENOSYS check would
break async zswap; validate crypto_acomp_req_seg(), virtual buffers, and
req->dlen > req->unit_size here, or leave decomp.req->unit_size at 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D8
