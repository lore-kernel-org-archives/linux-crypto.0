Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410615;
	b=dhat6meOVcqIuiNSLgaDQoDcF2dX4JhNlS6H3phUSVRcUJ8Lj0tKQ+Z6/lOSstmHu5nt
	 jPnJGYvREAHo0/oBCqy98ADGQ/DiQONARbd77XPUZieIx1TVicp79UUubQg1fotrAEKWA
	 wGs5bjLExsjYgqUEgBpS2L/RcGPrTTXGAFvNMG4YNJ1XzyWQSfTCShMMGRZ2mQy+w/UtO
	 ZMAmuPfC9Do0rCONsVUjK+o47X/2Zp0a2CI6Tw1Rl2togGguhJxZ22bTQfrZu5YiK1dmB
	 rXF15B2iHcCwxirT77yCjmDoqCjpocgXxMZUUpNmy0JrViiAqBIH5yKvDMT1KczrYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zRhttE9uPKmEMcWPH42tmHS3dbi6ScTMwNSZsNw7jFY=;
	b=TJ9nbF3Xj8dFErHZS03gH1Y79IBrrt3db/3CM2fO7IB9819xIYat0xx8cg+2bB8vebZE
	 6oqoaHIaFdXo6vG5Uf/OrGN7iiO4vNZ+2sBlRn2HUQXIxajZSnHMe70WVfkBGJxJksxYv
	 KQP/lj0g1zzxWt2wyFBlL0hjnmXNh64B1rGCOmmXPhr6Lsb2Rk56ATFu3xxP/ATZX8aEo
	 z4rL33e4kE2PdxLTE8+PZXvofrf6PKSopG53qpGZpky6oA2KAgLxdtcZZF0cc8UoQ4+FX
	 4SOtL3tLKNcRM7+EXwpml3aqpela+gX90/Q/ieWv8s6mJnVDIJPcsRvmMSYbsBp1jTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NJ/4Xk/e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96E0606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ/4Xk/e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 398041F00936;
	Wed, 16 Dec 2026 08:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410614;
	bh=zRhttE9uPKmEMcWPH42tmHS3dbi6ScTMwNSZsNw7jFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJ/4Xk/eUCv8zxznu3wkOUzl38rWPOlrsY/1mmPVuLMbB26JwmpvzutdCUcyCWNaK
	 oyVfWTe1G2MSSA/buZzk6/G5OKYHrZ96DrjiSyG1Qf72NweYvMNSmN+ZN2FGjNXj5t
	 KtbVxhpXLl76NiCHsOmtwwpXcdJWDaBojfB1B1bnRdlzUeDTUTvAjwUYRU3fYL3A/A
	 Wa41W3QDwVCqjAhTcMLGsnTqoRJAAkPrCjTe9WlFfUKzysYQ+q7UNd0y+8IlOPQsM5
	 B1ib1eiqoEGCZRh7AJkU8n2KWiXKynrY3k+0WM2TKP4HBmeUYreFWGFLgR/IY0PgoO
	 lVHuzBCEN6wOA==
Message-ID: <sashiko-outbox-272548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/10] mm: zswap: Store large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-4-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-4-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 16 Dec 2026 08:43:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: zswap: stale zswap_store_page() reference in
  zswap_entry_pool() comment
- [Low] mm: zswap: unaddressed maintainer request to drop
  zswap_store_context
--

commit 23b0b4c89ce60d2d335b7ac5c404749a7205b2a0
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches

This patch replaces zswap_store_page() with zswap_store_pages() to store la=
rge
folios in batches of up to ZSWAP_MAX_BATCH_SIZE (4) pages, introducing stru=
ct
zswap_store_context to hold per-folio and per-batch state.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index b3d83b932caa4..8343d0505b47c 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -225,6 +230,14 @@ struct zswap_entry {
> =20
>  static_assert(MAX_NUMNODES <=3D S16_MAX);
> =20
> +struct zswap_store_context {
> +	struct folio *folio;
> +	unsigned long folio_start;
> +	int nid;
> +	u8 nr_pages;
> +	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
> +};

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], can struct zswap_store_context be
dropped in favor of local variables?

In this patch it mixes two folio-wide fields (folio and nid) with three
per-batch fields overwritten each iteration, while pool and objcg remain
separate arguments so zswap_store_pages() takes five parameters.

Even after later patches in this series add wb_enabled, comp_ctx, and zs_po=
ol
to it, pool and objcg are still passed separately and zc.zs_pool duplicates
pool->zs_pool.

> +
>  /*
>   * No RCU section is needed around the returned pointer: a stored entry =
pins
>   * its pool via percpu_ref (taken in zswap_store_page()), so the id cann=
ot be

[Severity: Low]
This patch removes zswap_store_page() and replaces it with
zswap_store_pages(), so this comment above zswap_entry_pool() is now stale.

[1] https://lore.kernel.org/r/axb-okm7HaiQK6N2@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D3
