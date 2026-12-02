Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189917;
	b=nPId0Nvkg/pvsCVVKwRZObcsR/BO3Bj78cQPywU4gtrmUBpoRz772e/qiy1msBlVVZSF
	 rQfOb3QTt5WrbbKgMOUSu+HCgCKjGhGTtTzQ6c8NKFldjzK8J/lyn/XtKGppdBfiomPla
	 Z7Yg7BJ3vs+zCQCeYQA0p8m+1BvQRj+UuTArKDkYPWnqHzhwmavFe6aJtGndxBNSRsaVb
	 NZUf8zs9NLVsbltKjeF3UeaqtMyPXSKxkXoq1Gz9wSQG1RyG2effZuDVdJ+bBBz/uPCjA
	 qDCfhfgc4sjVDdlRWp/SjUdqz/GU9vks3NjHRyVy3lTLa8YST+qF5r+lCD/U/3DSbxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189917;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8XWGmMO4Ix3I2MUTEZ5HN0tCTKxTrb/utCts3FDBeEQ=;
	b=w0ICIL0Hhl7Lxyl4UakzgUuk8iyslLylM90RwVwtskENm5i0K9zzOfrPE5/TrI0VO69N
	 fy6E8j9ixqLu4MV1DZPjU2qDO/BN6KgLDM/N7vwmpkCCRUtzhFe4UBV+9qvwx8dvHxn76
	 XnObMVizdhw6xvOCklsypuyGMfAhRQSz0K9QehhgcerbCckbl5VPVtmw2GK/Np3j0D/Bp
	 5N5xixwYaCUuL5J/j3NIhRkqgwnkO6rwirGECM8HSXQtgiNNZtUFAk6XPeMigS4RuV9AI
	 sgkyO6YwOZpVbIpYDDXgoWixT0hjpvx/pfwUrP/lwUUFGDdPQ7cjsNGuL1TQq8qxj0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRS+6l1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC04606A327
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 05:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRS+6l1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EAD71F0089A;
	Wed,  2 Dec 2026 05:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189917;
	bh=8XWGmMO4Ix3I2MUTEZ5HN0tCTKxTrb/utCts3FDBeEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cRS+6l1w+swJtZd2MtpEbgrYTyqM5XeIzqOmJfJCyPzeM2R144HGL7OcocxdynXEh
	 QxvVnsFL////u8BUjElaPrj/jFGI57FAO2vTTkoNhu2usvpzJVI9+M7eKjF+U4mvv1
	 oZqx2cK6vxVdg0fC1Xa1KO0LbAqXodzB8OK0NNQRHgRJa7ES5cOhV2wETJOoQIEA9A
	 TgUTWFvnlc21LW9sBtMVr/EJIFzdUJlTcbHECQBXYtMONE+HrtbyQ70t9CqhRlp9of
	 Q/0IwVSDJgZfrXWDZsUuKPsSm+XhjFX1YCtVK6t2V3mUqEVHCq0HJi7sH3WA9xFWG/
	 CEkLWjf/XDp1Q==
Message-ID: <sashiko-outbox-244914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 05:38:36 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zswap: unconditional memcg walk in zswap_store() on
  compressible folios
--

commit b0a698a16636e6d780852601de469cf0d0c4e0bf
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Obtain folio's wb_enabled status once in zswap_store().

This commit queries mem_cgroup_zswap_writeback_enabled() once in
zswap_store() and passes the result down through zswap_store_page() to
zswap_compress().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index cdca497ef8dbb..c0c00696599b1 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, long=
 index,
>  	 * to the active LRU list in the case.
>  	 */
>  	if (comp_ret) {
> -		rcu_read_lock();
> -		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> -			rcu_read_unlock();
> +		if (!wb_enabled)
>  			goto unlock;
> -		}
> -		rcu_read_unlock();
>  		comp_ret =3D 0;
>  		dlen =3D PAGE_SIZE;
>  		dst =3D kmap_local_folio(folio, index * PAGE_SIZE);

[ ... ]

> @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
>  		mem_cgroup_put(memcg);
>  	}
> =20
> +	rcu_read_lock();
> +	wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
> +	rcu_read_unlock();
> +
>  	for (index =3D 0; index < nr_pages; ++index) {
> -		if (!zswap_store_page(folio, index, objcg, pool))
> +		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
>  			goto put_pool;
>  	}

[Severity: Medium]
Does hoisting mem_cgroup_zswap_writeback_enabled() into zswap_store()
add an unconditional cgroup hierarchy walk on the hot swap-out path for
compressible folios?

In zswap_compress(), wb_enabled is only checked inside the if (comp_ret)
fallback when a page fails to compress below PAGE_SIZE.  On the common
fast path where all pages in the folio compress normally (comp_ret =3D=3D 0=
),
mem_cgroup_zswap_writeback_enabled() was previously not called at all,
whereas zswap_store() now walks parent_mem_cgroup(memcg) up to the root
memcg on every folio store even when wb_enabled is never used.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.8090=
-1-kanchanapsridhar2026@gmail.com?part=3D6
