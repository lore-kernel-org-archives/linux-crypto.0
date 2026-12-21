Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883331;
	b=I4Xsuc3GJV1X89XSl6I1NcnK7oLDWPrZqCj+0hR+IaF53ySHKeZwV1IV/uPukdoQkoLT
	 JoxQ92zTDSl7Cc1oHo1Gty49htGpiMt4ntZAQntLi5WOT/tlWrnIjEpGXAh7coLLNu3at
	 RpknSHZIkTvvt/nSXuSrvnXR6leLLD9NJDRr4QF6eGzNm89FBssFVDWTJAJ3SnwtDEcal
	 BFluS/baY/4zhRU9qNcV6WS6nHY/1nkXQEScsJpL6/B5cy8JWEnF79JZfb6jb8QEXmnbo
	 uil+HF1H86puvCYgV/wWVgu193PusG1ZyCDJdT4HRvNNMwU7+hEprrf7YAS8TOjj7iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883331;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=CcpGtkSOIM0ggOOJ4gl+i24Is1Hie3xVV+39mB/JRj0=;
	b=V0zEGsMDjw4A0eBndH8o6df34XaYLSfmjdj6LwuKAqf4hIYaXLDEzB9YI8bKYWzKraOC
	 23kLKTyC5df6Tec2xv2l7hBvPs8xyWWaRWnfLk2j1/0jpw0vZFIQnJKzsyVgPewgEDSSq
	 MmlIkgnNQi4YMhBtt6VC1v0CuCoWhFzl8I5ZwLQ2p2tqOffWjO6ViTw/f9QnNCO1Wc4hJ
	 w93SXjiokSHL7YtGJkoWDJEo1gdCV0tTHgR3JgbgIi/vMfuvzmi1w7zYoDkkFsJowUmoq
	 r1WnBHURhWyxT9ZAPTyIBW2n6v6aqFxvB4E8EVJX9l7SgbvxygStWGzlXR5vGCbzDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvYg8aIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DA6606A333
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 20:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvYg8aIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2571F000DC
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 20:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883330;
	bh=CcpGtkSOIM0ggOOJ4gl+i24Is1Hie3xVV+39mB/JRj0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SvYg8aIff9g1SW/uY4xBuBfVo6nBJANzcdhE2RMBaCHwlU1IVsotiihfpoLBzdUQi
	 3o/V4fElffjAYDen6AhWdR4wYkZhZARJg9vslZq++5MIOCmg7hPHv/nEffI0sOj+V1
	 gJ4lyIJxLLcm5Lg6El53VHRcGYituMPhJnrXSz1Gy9tfVx4gBb/ZBiFyYuIP2U32/9
	 Pb22Ls7gosKSM4u+sc1G4O6l7gfW8okd9XCYfCDZ+cX5ox9JpFDmPC1yi8PTTV2Stk
	 NSPgqVc+6dxAGWECnOdheURqsRHzhDsbq1+Wzvy1QpW07kHGmC+VOHW2lgH/ZX7qxv
	 Fc3KUafAsOtHA==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so43260a12.0
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:02:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjnv4stNpMbsufda4K0XZW6SpwWTNvutwooD8jMowqgHSyByu+E/ICbw0IyCoxyn/dN0+3xxmq/LiGFSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnPpZI9/WOPGlOUlTsn3JADNY1Nna37mqCrB/JQ3fhL3fQhN+Y
	PPQnEfCIsWG2bmYaWCHjOovFcjSApn/MDbYdOi1qiiYKrsB+Y4w2ozCnrNnq4zRR/Fm7KI1hZXN
	rh7dYrAQ9hLKFoeQ1tgvR50vt3H1QII0=
X-Received: by 2002:a17:907:86a5:b0:c55:bfd9:921a with SMTP id
 a640c23a62f3a-c599c693ab6mr538321366b.9.1797883329707; Mon, 21 Dec 2026
 12:02:09 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com> <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 21 Dec 2026 12:01:57 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
X-Gm-Features: Aa3M54oMQrfBz9VhnxBFvCuKUBFyLWR57yXz9JzMbeDgUzZAFThZGLU6h-olYq8
Message-ID: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index f077e59a339f..13bbbaf5b75f 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6348,16 +6348,22 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  }
>
>  /**
> - * obj_cgroup_charge_zswap - charge compression backend memory
> + * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
> + *                                from compressing a batch of pages.
>   * @objcg: the object cgroup
> - * @size: size of compressed object
> + * @size: total compressed length of a batch of compressed objects
> + * @nr_pages: # of pages that were compressed to store in zswap
> + * @nr_incomp_pages: # of incompressible pages to store in zswap
>   *
>   * This forces the charge after obj_cgroup_may_zswap() allowed
>   * compression and storage in zswap for this cgroup to go ahead.
>   */
> -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
> +                                 u8 nr_pages, u8 nr_incomp_pages)
>  {
> +       unsigned int nr_whole_pages;
>         struct mem_cgroup *memcg;
> +       size_t rem;
>
>         if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
>                 return;
> @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
>
>         VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
>
> -       /* PF_MEMALLOC context, charging must succeed */
> -       if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> +       /*
> +        * PF_MEMALLOC context, charging must succeed. Charge whole pages
> +        * directly and pass only the sub-page remainder to obj_cgroup_charge()
> +        * to preserve the per-CPU obj_stock byte cache (which is u16-bounded
> +        * on 64KiB base-page kernels).
> +        */
> +       nr_whole_pages = size >> PAGE_SHIFT;
> +       rem = size & (PAGE_SIZE - 1);
> +       if (nr_whole_pages &&
> +           obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> +               VM_WARN_ON_ONCE(1);
> +       if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
>                 VM_WARN_ON_ONCE(1);

This is something that should probably be handled within
obj_cgroup_charge(), and perhaps have it depend on the u16-bound
directly.
