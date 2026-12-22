Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921804;
	b=PzLh3XuoX9j1Z6ZStyA7UGBFCfDVnJjd2A/rx1DY1MyTNQ0Wk1MCHsnb/+FqCa5tKBtC
	 +yRH/Nak54uc5r+VYzbMwerAolxNh6oKVsEvhHzgMNUXMyOZzeBXAqqgyzAAuJFF1gQZZ
	 HZ4A5La9fvujN/9Q4M4VnFkHEEbUrACZ1B8JugjAvLfCPHKgP2Tarmvq0hPzs7Fw1ruL8
	 GuXB8yGUq/pzhQk6ODL0XCJW9WOtoIcGZBG4PuKcoJyY/xCGVSGzUgynS11JQDUZVjtII
	 3F+nWS9G1HijAqIOQMVUI6pWIf9nPUv1jk5FVHmBPi931DWeU1M0Wd509rOVSytoFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SZnSKHLL45297RYgb0dVzRo6+pXbEkZcTnTHOBq/Qtg=;
	b=NqcXlsgiaUqGr4Bic4orPfqoApbhhIrOp9kdgwSR9b5KJodBc1fo5Twn+9nNu051yao9
	 t+EwnEN7nDKqXTZFamT79MD2vu8pBYsm9hIC66zEMHmMG7D9Zc6M275jvuQMSFwDgdkvE
	 y3fQkx/3FU/U6UVKMEZpHvOojjbQsqOAawsyyUOoT+NvqR2PuSbbS2tRzYcs7KeMPLRLL
	 aSFZArXXzSUVjs+hqQ5bhiz2wrHcL1PzeA031sWEByV25qTMU+n3GEgSdan1wTzD4D5C0
	 6S9BV30CSn1iy54ncQvXe7NZokK9UxxNigFTykQI1niYHkWc5lJHChRDVOEeIfRMbGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+3Wqgcj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70022606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+3Wqgcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3E31F000DB;
	Tue, 22 Dec 2026 06:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921804;
	bh=SZnSKHLL45297RYgb0dVzRo6+pXbEkZcTnTHOBq/Qtg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+3WqgcjcR8RMiK9nVF5y07rH7H5Bogzd6/MtCmw2zmFdYqc+TVUWl6FS8bIa7dUp
	 ceolSGgkvrI9bnHfG/afB7bCINKnnhHX0rXFizvS/mvsq2pti3+MQKqAZGgjQXKdnS
	 gRut9/kQRFo/5Ssx83dB/OioHhYUy9cr4bMaLPmmJntw/4U+lhHAODlQuehgGDrkFj
	 Sp0O9R5XUsRatVFyHwFe9eJbET696U/0rJkr34aUal2aPBM+5cnfp/EIm9H7mJfECE
	 eXeZuuBa1Dnj7KLJ+5HSm2f039dEfrXkuExbQaTpFhEkJRj6P52lnHt1uTklqNGyWV
	 SI3eAW/cSiCIQ==
Message-ID: <sashiko-outbox-283876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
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
Date: Tue, 22 Dec 2026 06:43:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: memcg: obj_cgroup_charge_zswap_many() splits batch into
  two page charges
--

commit 3fc2617b940ffc283bc5ad70bf59401fb6ec9be0
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched objcg charging/referencing and pool referencing

This commit batches pool referencing, objcg referencing, zswap atomic
counters, and objcg zswap charging in zswap_store_pages() by introducing
obj_cgroup_charge_zswap_many().

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index f077e59a339fb..13bbbaf5b75f9 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *o=
bjcg, size_t size)
> =20
>  	VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
> =20
> -	/* PF_MEMALLOC context, charging must succeed */
> -	if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> +	/*
> +	 * PF_MEMALLOC context, charging must succeed. Charge whole pages
> +	 * directly and pass only the sub-page remainder to obj_cgroup_charge()
> +	 * to preserve the per-CPU obj_stock byte cache (which is u16-bounded
> +	 * on 64KiB base-page kernels).
> +	 */
> +	nr_whole_pages =3D size >> PAGE_SHIFT;
> +	rem =3D size & (PAGE_SIZE - 1);
> +	if (nr_whole_pages &&
> +	    obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> +		VM_WARN_ON_ONCE(1);
> +	if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
>  		VM_WARN_ON_ONCE(1);

[Severity: Medium]
Does splitting the batch into separate obj_cgroup_charge_pages() and
obj_cgroup_charge() calls defeat the charging batching here?

When nr_whole_pages >=3D 1 and rem > 0, obj_cgroup_charge() misses
consume_obj_stock() with probability rem / PAGE_SIZE and issues a second
obj_cgroup_charge_pages() call.  Under PF_MEMALLOC reclaim,
try_charge_memcg() skips restocking memcg_stock.

For 4-page batches in the 2:1 to 4:1 compression range
(nr_whole_pages =3D=3D 1), that averages 1 + rem / PAGE_SIZE hierarchical
page_counter_charge() calls per batch, matching the unbatched baseline
and leaving atomic contention on memcg->memory.usage unchanged.

In addition, on 4KiB base-page kernels, incompressible order-0 pages
(size =3D=3D PAGE_SIZE, rem =3D=3D 0) now bypass consume_obj_stock() comple=
tely
instead of consuming cached bytes on-CPU when obj_stock holds at least
PAGE_SIZE bytes.

Checking consume_obj_stock(objcg, rem) first and, on a miss, charging
nr_whole_pages + 1 pages in one obj_cgroup_charge_pages() call followed by
refill_obj_stock(objcg, PAGE_SIZE - rem, false) would cap each batch to at
most one page charge while keeping obj_stock within u16 on 64KiB kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D4
