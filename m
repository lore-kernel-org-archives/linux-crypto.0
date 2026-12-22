Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921803;
	b=KhvI5gB9xnVnw/Tmi11hHvri+P731MtbqrirVPkTDLjL9ysp2bp2XGPAQHrKJPXfn6cU
	 lr1UG3LSKw+/+3yQCjvIroh26KWAKx3Y97eH6sAxgAqxshuNLWAQhZnnJHz91Umh5DcvQ
	 O6NLxiPWwlfhWeuTw7cJh3GqwT7zBKvyujKqgyAF+ron92iY7mPRswJSDsYwLnB6k7rGx
	 Ivca69Lqq9RriDlVb7u3xGmJLucIti0r2rTExld2Xxyu4a5ktcyLXN3CPQPxHMCxnhDvZ
	 Y8e5czfE614ZIwb94GaW2VfRETIABsAXg6UQhIzelnT2Kl6TdeBFT+0m1ja6aN6LVOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=phh7Xxb/Y31IIpAeK8NyEc7O9V2QhXK/SVEwW5Hz1ts=;
	b=BgsTXETJDdV4j2UiS4rtZ3Rw9fqtmfjdBDCoAG8xoybQ7cGrsm0j/KJQiaPZjtM7mT3Z
	 acnfLuCjGmxXzCYnLLXwUE0JLEcG5rfWLxgUeY4k8SDN5vi5oMui4Xy0rCon9Fi41/XQv
	 yyKpPBTDLT9O0lcp5/hJL7TGXn3HNzyrO0RvOYgrkGls/ZHDRuKhvgDcx1Lx/owUJv6QJ
	 ltjkC3hhySYf34PzuvcdKQnAziqQaBOMP/jH8HaiKZQdSkbKpIB7CBO5OpPfKR14ukPWY
	 KUm50HEzQwGgAuoNWGcO7uU28+pZQ06oziTCdXt3VBbjrnufkqlht+uOn5FrLjp9YCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YACQwtzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A20E606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YACQwtzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649F41F000D9;
	Tue, 22 Dec 2026 06:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921803;
	bh=phh7Xxb/Y31IIpAeK8NyEc7O9V2QhXK/SVEwW5Hz1ts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YACQwtzI/V5rfeZAsFBj9t0kPS/49awVKpX46tcqDI578TWvCaxeGaohIL2Wga7cD
	 8rQ+C7cG5yXC1GPnURfXDeSTAiWDvzxpSbBeip0Bu7hY5Gvz6s7fq+tlAaH5oSgOVg
	 cykjMdUm8VGukdh8yAnRWMFBBvkL/+KF+SUCPZdUxGycQ+l34ZoM5O+Qsyq0nzWb6Q
	 DVNPYFj9oFNx3I9yVs2O70X+UkEBexE62W7syK47mBveeMfKTdsMNx3S0yECc82r5a
	 vHSHYSdHHb9MGuP8Tx6JlZzyiQ9qbWrDU0W6VCYXmhlhF1X0/EQrV+zeG/kHJhMMaK
	 Nawdb4lEKVxyw==
Message-ID: <sashiko-outbox-283875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/10] mm: zswap: Store large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-4-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-4-kanchanapsridhar2026@gmail.com>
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
Date: Tue, 22 Dec 2026 06:43:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: zswap: drop or fix struct zswap_store_context in
  zswap_store()
--

commit 88eb352381b6dc22b532ed96116f60ef055281be
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches

This commit replaces zswap_store_page() with zswap_store_pages() to store
large folios in batches of up to 4 pages, and introduces struct
zswap_store_context to hold store state across batches.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index b3d83b932caa4..87613267985b6 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -225,9 +230,17 @@ struct zswap_entry {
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
dropped?  The commit message says it caches batch-invariant state and
keeps parameter lists concise, but it mixes two folio-wide fields
(folio, nid) with three per-batch fields (folio_start, nr_pages, entries[]).

Batch-invariant pool and objcg are still passed separately, giving
zswap_store_pages() five parameters instead of four.  Declaring and
zero-initializing zc at the top of zswap_store() also keeps the 56-byte
struct live on the reclaim stack across shrink_memcg() writeback I/O.

[1] https://lore.kernel.org/r/axb-okm7HaiQK6N2@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D3
