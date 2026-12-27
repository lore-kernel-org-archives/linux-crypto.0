Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370419;
	b=zqyx+NULKyYdVSfWCSbap1p2/cK6Dx89SBVFo7lYqMjREDmUKAw5qFR6N1ZAlwRmawbB
	 8mnqIx95sE0K8x94oqpZ2Qp5KTrVMS4PCyeVOhwtjVCdoLhiAn5bvgXSDbBLfkoyvW4U9
	 xP64Z/LFnaaE2OQlpo5IbZ6KtX33tBLJjG9QybSVo47Z0NTkDmrHOReScKdvuwnlXcpUu
	 K0CN70f5JVA9H/cbvTZnw/Qh0kpPOg7UeMuh7PavwvAFg9A03Z8t3u1Lr8BeUH3m752cE
	 /lAfP/12ZUEpmadzFrKggjgI2eATcOwyU4331KzNc9y7afd9kn7w1p/EIxYIum1wLAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
	b=liEr4qXfjw2t2iL9LxO/pJbicFp9BVPnW8MVaynhoAAOxtXKAoT0eAimYkTSVvGXNvQz
	 U/kTvvtlh6s+AAyhziuhcv6YYrul8e+L3/4arrpUwKv5j+h1yUVKQA4ghXpXYnY4rAmUf
	 eBbY1AOyLNrjdv3pdz+yWt7YpR/0X2d7f0E/cmm3mf856NYQARNu5YWYoHk6LxAew5OGW
	 WT9t4e1HgJHGjwjg/T+8raPm0Wn7elkYFfrUJ4UJWPbBDD6gjf99b+qwamwTocH9/AOJt
	 bn0UwySbvn1zLOMF9ueyv27TkBaCFPhtfodkmlRx/b+KoBLgZWDeecloxovUnKp/QCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKyIZIVy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDEE606A31A
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKyIZIVy
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c29300ebadso35902191fa.3
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:20:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370418; cv=none;
        d=google.com; s=arc-20260327;
        b=PS68Ly+EAIx+vEuQ1NeDVgK9jPNqktATmwah37hHcXJ3Y0DwhPJ11yPUBTkSXKqQN8
         Kl9TzIAuFBQzYu3uatfMwNC0DhGOG2QUfOfbLZ9es/j+/10TtbjavjLaUj/N7OU1ayGm
         FOQCxJ7zTHyXA33tIbfsJOIrHsqzUFBFMNrP5LnqYooc27cv4D29XX/vujZnYazb3HP2
         nqoCkE9yr++rV4rYM5JpCIi1SA82CL/slZedNppDekRlvY+ApFt7PJE5kb35iAyIVXIL
         k3nQAidW4vRG9Bpycvdaz+HnU/hB9gOJC33JRit8lgrL+I3ATSBKVh6zgeIJNAb9uYqo
         O92g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        fh=l7iYGoPCl7dcf9aUXrrxm6DvlAn/Y6Q71NJ+aNUIp/8=;
        b=OgJ0EdEplZQMF6Ih4u/yZa40q7QJjEn+OJzNta+A2ZTbBTaB1eGwai+xWtrz07pdQd
         xHTX+yFrd0BvF9LinOgD1i4s4kF0M+bzid0JtmsCCBX6O3PllDLO/OV5skCsdPL8K81Z
         Ercsey6jADvrIKr+cGm8Jgonv0M5Gs0cxKsJ9QdBohooS9LpqDOva6+hZBPUIWSpzUoO
         STWUCNZ5BwS5gqg5Aa59BJLDflA6G8AU0IPmgp5yUpjmZ/UvF/AGCLl3WEIZJRBwEhe4
         nLvjhoewBaj/78xbzOTX17+6VW4x7J5B0B6O9aPx6shKClsaZpz/8q326yOzGL8ptpfp
         Gsbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370418; x=1798975218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        b=LKyIZIVyqMu5uBLiNVaBDXD58GW8MS6SihtHV3fQETynbIEPUiMcjrRb4RYraOLC7c
         Os5Xo+Lz3OCbNmK0AEdO2uP/EhTMrcm603a3aITLYZHXaA6CszoXHoTn8vvCdk6ra/bp
         9izMPmvrjTBBYzmBt8WihQQ8ALUEuZ6I9BhO1hYbnsUjETZqnBhq+fqWEd721gOpTZXs
         Ko+naWKEfUkXHqe/DvazYM9kpfv28Qn+xzyEZsHqTkwntcgJjTcSZ34pYelEi1iCjjnC
         W9jBkxFCVj4DHLbad9UxjNZl4JKnBKrIijgTuEV0/wHm3aFRu9UGfVFg780drcz79EIZ
         1QaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370418; x=1798975218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        b=cSVvk5n9TRZlfHvH19C7Z+CRR3U06Ru3E1kcYD/iXQAfVII/L2uR/FjiPmfJODvPdi
         AQaO4o0+kCOKalf8HZlYfUIXkhQEjBrjr+fKL4udLDh8IyiUgm99zQEjGIncqxIarNDh
         OiEnT0aqnKzNChqyY54s6qFGMqFEGgRJ76hCxbJaJCLc3O+vH9GEB4aHq7+JjMs/sYPk
         Il4LOOp+0LmFNBMeacxAnis7VYI14zLLNNKbgGJ++vqBLD42jvlsifUMx9yUrqQ6lYvI
         /H5BTZbiKRwV71MhfMgNvBh+361X3xfXdcz4UG7nHGhp5y34bMqo2JKef0f2Fnd5/M3a
         ddmw==
X-Forwarded-Encrypted: i=1; AL+hErHJeJxUOZ2pn610B1/rkrSu7iZ9uQob9576qCBdF7GOtFAeMNbJBKEmMuZ99MbbIw0QpqEEpbemvdJzIq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2A/sUSDJ2TjVKL18yd0VXy8ZQ7eA/UWMeKcfe5VTqTC1imCX9
	slZF0H34qI1IILl/+ONitnW1Z7bL32blJTyibiJE8A5953mjk4GLTOlyZm+hHKndCwqylKuaLBB
	4fnHGQHfEzeUadmTwEOQmsClCuhT8IYA=
X-Gm-Gg: AZFdTZcvSZUUIlc/E1bIqS6EIIaIqdCvHjJRXDojr3tNJuxrTeueemGVuuhAo04x9UJ
	VjsVZRMQSNM/NuWVbVRKVFOHb3mOM/ka71y6VFjeP9ky5LbCGPdRVjlAayGuZMF3g04c3iVEyCu
	PDTMsAeXyg19GjRCOZcuzdnh6PYAAQhpm0SOiBzNy6KmUpXGCsIzQuDU/QqTEfevNq2gRUpT7Sj
	vZuNv0d9YZ3WGOZ6TD8M+muauWmdHZgi19clbfYfD4Aakbvrl1oORb4l+1VdGZ/F5lyg6HPMQeJ
	o0FBz56WpTYppWWg/J3ONs84GSLGG0M085nCKP5aUBpC7XLKSDnW3Wmh5OBZlsnQBJX/P48eP3x
	BsuaxeVYcdUpTDsdr0dH9IRH46p9ouoBTEoy0jdnR9YPHI0vamKYpbP+0PUSOEJowVvEsdeqCOY
	4Ow4w=
X-Received: by 2002:a05:6512:3042:b0:5c3:a80f:ba1a with SMTP id
 2adb3069b0e04-5c5a3d00d2cmr3812194e87.23.1798370417487; Sun, 27 Dec 2026
 03:20:17 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-9-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283880@kernel.org>
In-Reply-To: <sashiko-outbox-283880@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:05 -0800
X-Gm-Features: Aa3M54o5hsR58fKfEQeYtbYs-CrLBGa4rzASo0ujPZRqqItDKDX5cCcytnQsV1s
Message-ID: <CACpmpofyE+B1zE6EXx7eBieiwV=s1AYS=zb_gaLLE3vxsdnJsw@mail.gmail.com>
Subject: Re: [PATCH v8 08/10] crypto: acomp - Add trivial segmentation wrapper
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
>   -ENOSYS check
> - [Low] crypto: acomp: unreachable unit_size check in
>   crypto_acomp_compress()
> - [Low] crypto: acomp: missing header docs for unit_size dst sg->length
>   contract
> --
>
> commit 390048f460d23ec1d6fa681163e19fabad09e563
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> crypto: acomp - Add trivial segmentation wrapper
>
> This commit adds a single-segment wrapper in crypto_acomp_compress() so
> existing compression algorithms without native segmentation support can
> accept a single-unit req->unit_size request and report the output length
> or errno via req->dst->length.  It also marks the fast-path helpers
> __always_inline and adds a unit_size check in crypto_acomp_decompress().
>
> > diff --git a/crypto/acompress.c b/crypto/acompress.c
> > index c8b4b8589769e..738e7fcdc955e 100644
> > --- a/crypto/acompress.c
> > +++ b/crypto/acompress.c
>
> [ ... ]
>
> > @@ -269,20 +277,68 @@ static int acomp_do_req_chain(struct acomp_req *r=
eq, bool comp)
>
> [ ... ]
>
> > +static inline int crypto_acomp_init_dst_lengths(struct acomp_req *req)
> > +{
> > +     struct scatterlist *sg =3D req->dst;
> > +     unsigned int rem =3D req->slen;
> > +
> > +     while (sg && rem) {
> > +             sg->length =3D req->unit_size;
> > +             rem -=3D min(rem, req->unit_size);
> > +             sg =3D sg_next(sg);
> > +     }
> > +
> > +     return unlikely(rem) ? -EINVAL : 0;
> > +}
> > +
> >  int crypto_acomp_compress(struct acomp_req *req)
> >  {
> >       struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);
> >
> > +     if (likely(req->unit_size && (req->unit_size =3D=3D req->slen) &&
> > +                acomp_request_issg(req) && req->dst &&
> > +                !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
> > +             int err;
> > +
> > +             req->dst->length =3D req->unit_size;
> > +             err =3D tfm->compress(req);
> > +             req->dst->length =3D unlikely(err) ? err : req->dlen;
> > +             return err;
> > +     }
>
> [Severity: Low]
> Should the req->unit_size contract for req->dst be documented in the
> kernel-doc for acomp_request_set_unit_size() and crypto_acomp_compress()
> in include/crypto/acompress.h?
>
> Unlike normal scatterlist APIs where sg->length is caller-owned,
> crypto_acomp_compress() overwrites each destination sg->length with
> req->unit_size on entry, writes req->dlen or a negative errno back on
> completion, and rejects virtual or NULL destinations with -EINVAL.
>
> The commit message notes these requirements, but callers reading only
> include/crypto/acompress.h could pass undersized destination buffers or
> misinterpret req->dst->length.

Thanks for this suggestion. I have documented this in acompress.h.

>
> > +     if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req=
->dst)))
> > +             return -EINVAL;
> > +
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> > +     if (req->unit_size && acomp_request_issg(req)) {
> > +             int err =3D crypto_acomp_init_dst_lengths(req);
> > +
> > +             if (unlikely(err))
> > +                     return err;
> > +
> > +             if (crypto_acomp_req_seg(tfm))
> > +                     return tfm->compress(req);
> > +
> > +             if (unlikely(req->slen > req->unit_size))
> > +                     return -ENOSYS;
> > +
> > +             return acomp_do_req_chain(req, true);
> > +     }
> > +
> > +     if (unlikely(req->unit_size && (req->slen > req->unit_size)))
> > +             return -ENOSYS;
>
> [Severity: Low]
> Is the second req->unit_size check here unreachable?
>
> The earlier check returns -EINVAL when req->unit_size is non-zero and
> acomp_request_isvirt(req) is true, which is the exact negation of
> acomp_request_issg(req).  That makes && acomp_request_issg(req) redundant=
,
> and every path in that block returns, so req->unit_size is always zero he=
re.
>

I would like to keep the second req->unit_size check as a guard before
the code falls through to crypto_acomp_req_virt(tfm) or
acomp_do_req_chain(). In case this procedure is modified in future, it
helps to directly codify the intent here that the next two lines do
not handle this case.

> [ ... ]
>
> > @@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
> >
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> >       if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> > -             return crypto_acomp_reqtfm(req)->decompress(req);
> > +             return tfm->decompress(req);
> > +
> > +     if (unlikely(req->unit_size))
> > +             return -ENOSYS;
> > +
> >       return acomp_do_req_chain(req, false);
> >  }
>
> [Severity: Medium]
> Does the early return for crypto_acomp_req_virt(tfm) ||
> acomp_request_issg(req) bypass the req->unit_size check below?
>
> Segmented batch decompression uses scatterlists, so acomp_request_issg()
> is true and multi-segment requests with req->dlen > req->unit_size on
> algorithms without CRYPTO_ALG_REQ_SEG go straight to tfm->decompress() as
> a single unsegmented stream instead of returning -ENOSYS.
>
> Virtual-address requests with non-zero req->unit_size also behave
> inconsistently, running on CRYPTO_ALG_REQ_VIRT algorithms while returning
> -ENOSYS on others instead of -EINVAL.
>
> Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE for as=
ync
> decompression, so moving an unconditional check above the early return
> would break zswap; either leave decomp.req->unit_size at 0 in zswap or
> validate virtual buffers, crypto_acomp_req_seg(tfm), and req->dlen first.

crypto_acomp doesn't handle decompression batching yet. I also do not
want to add latency to the existing decompression path. I have set the
req->unit_size to 0 for the async decomp req in zswap.


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D8
