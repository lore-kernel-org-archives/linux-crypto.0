Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410617;
	b=jSuNnZOHyWtM5WS2NWw/yLqCig0okKQm1q+1Kfk4vMFkXsRWkge8SDFND3eFdgAlWDcA
	 qBAoleC54N8JuKPHqQT06DEPX7gm+/jmiBB9GZF/mb04cQDvOuw5z3NrIfuRv0MnE6Brn
	 MIZvM2b4m4aZSEg9/dSxcJBJZlgOt5xocFvPFXU/55nh880VNc/Q9FP1TVdq3Xc0iqg2H
	 E4r5gGqkDBG5sCuYrwv2Ii5RXg/dekVvERGJVOJmZRpUuJ2a1tIfLbGIj6lTGgdhTysln
	 mkunRM6Yd6e/Hxz6IoZt32DxeE/XOPcR5Ltgc9x8XhF6nHb28vnKEQRusqLFwlEgdAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C5KbccuQDqO+Cfq70OQpNYcjigdQfxGfOlN8NoqFXjg=;
	b=UlQrGyMN7PDFZVU2RkC1RK6syFBXAP1ymVec8FKp5NK0U5pLz7QUCn0/3Bb3RlPIuznQ
	 2zT+pO6LNzn6YZTbf4IBqebCbEx5Idd8oP8H8BFr9nVDW45LkqoCX+MUIp+y/+JN1l6dW
	 rZdHqPYBcHs7IynFfMkDTpYwhzb8cjC48ibsUpu5FoMEaMcxQ1RFPTVJDNGLMcieOS5tX
	 HNPuG5/1MUVrXGF/b1F3QrqnYZnhxGiYDZWvxizZImkcO4EEuY3XgkOlQlVS6aK+nmQNA
	 Pru2Wkk9jj8EiaMgK1AGUiFh/aSNihGQrWO5v7oM+vVr7s3VMDsOF6vfwcfpw6W6f8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFswlznQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04600606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFswlznQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47AA01F00936;
	Wed, 16 Dec 2026 08:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410616;
	bh=C5KbccuQDqO+Cfq70OQpNYcjigdQfxGfOlN8NoqFXjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aFswlznQ51n9HLkBjPy+ldE1Wpyh7JIB70ZBRm1pmbELzmrHG3FTF2FdN2sFclfDW
	 /rm8hAzTozoN2dig3bf7wG/BmQjZ1odFP7lEhfoVYAhixWcAzy2zUvqeAHWS9fC7Dk
	 qwjiyDAYHuDRYYCeHqjamOyOhfYEkaThrGWQPDJXna1/xH+Zj6XU1KqcT9+vI8r40g
	 PDDRfZ9ktJ6FylZ6cKC6rGuOHXTF0ltDebu7t6h/gXKb7aGn2+dfjDehaJRnOUKFyH
	 oHKTpPTqOFE1u667TiK7/9XiNnGhKqZWD3UciUbX/bdwsp6jmKfn8F5fZRUB/LlY1s
	 FciolCwsFmrMQ==
Message-ID: <sashiko-outbox-272550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/10] mm: zswap: Batched entry initialization and
 xarray stores
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-6-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-6-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 16 Dec 2026 08:43:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: zswap: undisclosed xa_store() error-unwinding change in
  commit message
--

commit 4c91bf08e2764d5c340f120fa1dc24735b376d93
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

> mm: zswap: Batched entry initialization and xarray stores
>
> Two other phases of zswap_store_pages() are broken down into
> routines that work on a batch of data when a large folio is being
> processed:
>
>  zswap_init_entries()
>  zswap_tree_stores()
>
> We thereby keep the working set for each of the core store
> functionalities (alloc/initialize zswap entries, pool/objcg reference
> increments, objcg charging) to be focused on a batch, thereby minimizing
> cache evictions and benefiting from cache locality.
>
> The struct zswap_store_context is used to pass constraints and data
> among these batching components. The resulting code is highly simplified
> and maintainable, where each of the batching sub-routines of
> zswap_store() can be optimized modularly.
>
> Performance validation with ZSTD on Intel Sapphire Rapids:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> usemem30 with Silesia dataset at 100% over-commit:
>   usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
>   Cgroup memory.high: 90G
>   zswap max_pool_percent: 50%
>   zswap compressor: ZSTD
>   mTHP enabled: 2048kB
>
>                          before          after
>  ------------------------------------------------
>  Workload metrics (Average across 10 iterations):
>
>  Sys time (sec)      3,731.5372     3,710.4901
>  CoV Sys time             0.63%          0.69%
>  Throughput (KB/s)       63,260         63,705
>  CoV Throughput           0.71%          0.86%
>  ------------------------------------------------
>
>  CoV (Variance):
>    Coefficient of variation (relative standard deviation) measures
>    spread relative to the mean rather than statistical variance.
>
> Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

[Severity: Low]
Should this commit message mention the xa_store() error-unwinding change, or
should that fix be folded into commit "mm: zswap: Batched objcg
charging/referencing and pool referencing"?

The commit message describes this patch only as a refactoring, but
zswap_tree_stores() now rolls back [0, store_fail_idx) from the xarray and
LRU on xa_store() failure, and zswap_store_pages() frees all batch entries
directly instead of leaving them for zswap_entry_free().

This fixes a bug in commit "mm: zswap: Batched objcg charging/referencing a=
nd
pool referencing", where zswap_entry_free() would drop pool/objcg references
and uncharge counters that were never acquired.  Folding the fix into that
earlier patch would also keep the series bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D5
