Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370410;
	b=yy0hnF9fgKGk4Gf2EuYvsJeMIeKMXzOI3519UtenGuNs52adFze03zHUKYLefNdvKQtO
	 DyrCsoyZkthl2AyJBf40AfU4F2ErubQuDpE+DAhwQ9L4Yjm8qp/55736J5iFdixjejmkQ
	 mjk31xXUvIBjkT4Xuon1IyNl9zRoy+bR20kUxNrnQxuQIFaSuDdlONZnnyUS96yCmmwOl
	 DtUmTweXvz0z5q02Idamm27Gq+0aFLE57kOPTlp6q7MF58nPz5hY1OlMDpjs4y21/RHKh
	 nUKN9ct77vBXudEDrgu+kxRPxnF7ygnkIMDXUJzGUST2wC1hkpG51/8rzllI1T3v2lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
	b=qznQhzE9wnpmZYv3lBbcchzI0WRvRzVg6MTLA1yazjzz4nsX6COg3aENE7rkkpZUATo8
	 bhUKSvT57SZVj5bNiamIK/f6gjHBduPEAmXbnLQ8RunuoA8k08yBG38M/W80mFU6VdONM
	 7NmJGy8EIUvcOVFhk94aGPKhrt2SYQoMYAejlgQfVgqMOGBPDcjRhxcrEu0vuyaTnqPli
	 jZrfGhBpQyJhyNBNkjP1KGucMPcPdikoYrPa2e3w1EEwJVkv9eTjHmKV8Q00iwI9cBdXJ
	 qOM5N+JbrAv+Zi45gxKXj2Th6vXxJ1kj1WJkw7T7mnuD6RJ6EcgQIOKZUZwvKS8T9Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7GioR5x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAEC606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7GioR5x
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5c022939aso3081477e87.3
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:20:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370409; cv=none;
        d=google.com; s=arc-20260327;
        b=WQ0qz6+gyqpF6N6yRy8hO/kqM8Ky/98MMemHH80a5nqIwSjbrYcOOEP2PrHInzVBbR
         pw+904w+sLoznHNT6zPDSPW5MKRibtvE6E6C/w2C3P3/KUGmLGH5nQqXLZ98RDfEycTJ
         23Rb7MoeKu+k0i+vxTf3v8I1Tg3C1scIH14muFGSFKdNO1u1lRhtiSlf/1K0w0UUl6ux
         zQR54dc7XmD0tcBRIg4KRV/r8sHH5wO8UcBXJTAXZmujL2Jq4BNH13qUs/SImhKLhez9
         J4IJJbtQyG5fbfbrbUrUDfdtkuRgKIflwFfa7GYnmEOqThmj/Z0WaOS3Gw9vO2z8yZmM
         qtEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        fh=6XsOK51b9r2PWGFKUhjpX5PgJz1ms/RFVNGT9i2Xqcs=;
        b=cHZHovtfANA2JRJWX+6rcxGHyuuXfN/IQ2Pzhmu/LIFFiuFRjzQdDPvfwXhr2deVwG
         7/7C3nOTY/7qsR6u2YDfZZlgbU07Ulu2QVipzr/JBe1z5eqw4XkWwwWE7Qqx+7OkBowA
         pdTIYkBS+2yKh+ztd0fAnhJHuioW8JOz02YnyRXjI1Cc/7WqmIdo23EYNB7YLd3/IU3X
         JQUFLINg178NcR3jqQCfQmYiLjDTprFDAWF9sEVfHfgcdC0L4WRb5f52ryhd3zp2bZsN
         gqRld4hFBAakxG1CyJCDN8eyJhD0q8d8rq8NQ3YQhKuiY7Hi0GuOY8GCnFODLzp5zbCs
         nduA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370409; x=1798975209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        b=U7GioR5xfXijP1FtQ93cYFFUjtWqRa/9TplG+2KRN7urLls+HBN11e+Sh1Smp3RXSf
         /1vsW5WAW3Rno0PRU1iPTDyWF6pbyKCbi+y9YTaSmpDwCe98EDqgwytP2gL4awDsUY5I
         ZqqzfVmp0ImIvgtJqxUhWbwbDs40xvfqLb09yj5QYnb/pvwPsyADgPCq6Hdib757XKWe
         GTn/9Yo4yvrmIv9Kx0JhHgAynqXU49BRy5G1n9IPyfK70uKslz57IEaOxWBjW64M+yeM
         5b5Z1RsMdPFlkIx1/Joo7Nt5RmCl9nL/cSuO26MAiNUs5lbVPZSHfiU9cWeosGBmoviW
         iBHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370409; x=1798975209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        b=KLaUX2hvW3H7Oi0u5GSi6vGmk7kvh6/BNSpvs4k2wbRg8Nqy2oEOC8Rzz7tdGO1GFh
         PGWkXTHQzNau2psIpTC98VHnSsXaSKPPak48lxdA1dDe9Jf6/XHSxZrnu84yU/pjNJj9
         s2c6N/tbUxF+dtGqr7Ow/IGtd/N1ewY4MIEKDXpB5InGyv3b3erG4DfcAstVDgTmoyhF
         rYx6YHBcbaZqEc66ofjE/tpl32Lp5bCoDACW/vbU+yR5AzYu28Qi0WJKtySIqk85ziRe
         O1EadgV1OabZAq+OSV4hUiyksqB1cAtqFtxb3GUbXQ93Lx2KO9KGmBwAm0amPaTUWb19
         3/NA==
X-Forwarded-Encrypted: i=1; AL+hErFmTh8l8mPun+QbyEkEvNdsPOZQuYIK0Hi/T4gq6RxC9XM35yZlcodBq5IamJMJmVHJMjDCRrE/WOboo9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uElBR+KVWulJsWp2Z8gdBFY9DV/jziMgWYcs7iTo2pseCxIgV8m
	fxZkoOcSDoCotREaaaT10n38fzle01a7JzngBiVSlICMGLXfbcOsOecba/Xd5b2nymuLdFCLLhC
	Vzp2+I5pMReTjn2Nc7uDU5CeLudOVJ1M=
X-Gm-Gg: AZFdTZdiW5j5K9r7s6EYmAmAW1pgd6QpK8liT030dKrvURgV+lNjwmXPMKcXjAjWIur
	uO9p+ITINfrPMKHEG0+pLVIdpfoTve9xsGSAeFSqHDMj893cN4AGuQjVAyKiAkrTLO3bpUUBVg7
	WGnqffwG9E/6cti8sats3XQLwppBgKVRpSUz9GJvzaMmRTndYfsT/Fw5DpiiDjrLZAaAW1SzMNj
	2ont6NlWo4p4C+oqAJYSIU/DPhl9mXpwpbDKBSgJXfntWxNRb1Niz8fiKY4sEMt1ayCflpDvcry
	4YiLMUnj/3758+JQjTg22/GNuoe2eBjKxILoAtrpumMFLawqzmagjpv6BLfGszmzn1z9Ktk72Cm
	8XjRM/+iOmDxZndR850tsV9BHCNpsYBpd8cBCHZfLnCiyfkKaJ3lUtOdzmA==
X-Received: by 2002:a05:6512:3b2b:b0:5c5:14ec:cd96 with SMTP id
 2adb3069b0e04-5c5a3ae49f3mr2941863e87.9.1798370408315; Sun, 27 Dec 2026
 03:20:08 -0800 (PST)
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
 <20261221064238.7333-5-kanchanapsridhar2026@gmail.com> <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
In-Reply-To: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:19:55 -0800
X-Gm-Features: Aa3M54oRcsWB8lVUS7UMMT5twWJxZj0pjD4r2uyXIF_jbrZ4yfAhNAxrrNJ90S0
Message-ID: <CACpmpocp6axNPRazbLgF7fDzfG66sS5HGVjCA7Dua1zgR2ENjQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:02=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339f..13bbbaf5b75f 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -6348,16 +6348,22 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *ob=
jcg)
> >  }
> >
> >  /**
> > - * obj_cgroup_charge_zswap - charge compression backend memory
> > + * obj_cgroup_charge_zswap_many - bulk charge compression backend memo=
ry
> > + *                                from compressing a batch of pages.
> >   * @objcg: the object cgroup
> > - * @size: size of compressed object
> > + * @size: total compressed length of a batch of compressed objects
> > + * @nr_pages: # of pages that were compressed to store in zswap
> > + * @nr_incomp_pages: # of incompressible pages to store in zswap
> >   *
> >   * This forces the charge after obj_cgroup_may_zswap() allowed
> >   * compression and storage in zswap for this cgroup to go ahead.
> >   */
> > -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> > +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t siz=
e,
> > +                                 u8 nr_pages, u8 nr_incomp_pages)
> >  {
> > +       unsigned int nr_whole_pages;
> >         struct mem_cgroup *memcg;
> > +       size_t rem;
> >
> >         if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
> >                 return;
> > @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup =
*objcg, size_t size)
> >
> >         VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
> >
> > -       /* PF_MEMALLOC context, charging must succeed */
> > -       if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> > +       /*
> > +        * PF_MEMALLOC context, charging must succeed. Charge whole pag=
es
> > +        * directly and pass only the sub-page remainder to obj_cgroup_=
charge()
> > +        * to preserve the per-CPU obj_stock byte cache (which is u16-b=
ounded
> > +        * on 64KiB base-page kernels).
> > +        */
> > +       nr_whole_pages =3D size >> PAGE_SHIFT;
> > +       rem =3D size & (PAGE_SIZE - 1);
> > +       if (nr_whole_pages &&
> > +           obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> > +               VM_WARN_ON_ONCE(1);
> > +       if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
> >                 VM_WARN_ON_ONCE(1);
>
> This is something that should probably be handled within
> obj_cgroup_charge(), and perhaps have it depend on the u16-bound
> directly.

Done.
