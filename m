Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991608;
	b=TpbsRooM+ixzjBJT1A90bVF2BBfDCJEuEDrt+wWHPgi03i4iLCKdqEUFY+5m6ZLiiMZy
	 Xn63ZJrzzhVC4tmwzeCnbFuSlRmXzGyMQGAawUjq393gw/XoGVg/N3p5ahJYzuZvvG48S
	 dwHGyd4rI/FzLMg2Xu8he5irIyKuzy5iO47X5oLCw54/+WDt+sijAtODW4aVh9q50MxFL
	 pEFyEOhgPhhF/PU9bVdruWZoW0rf+bxaT/OhDOjjs1W7+WNc3yibQL4lchyveHBXdXVDS
	 k00ltLtp3OrTqbRQ5RcH5KHCKfKgNdqF/3oALpC2Zyo8H/J1VKQAp+jeKL1PGz3blUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991608;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Vc/R3ciplAb7UesDmkbA70cneaO4KZ+/l5BWqUBTFl4=;
	b=LJ5qrY0PP+a7zpQx804PqKhb34TtY5xh4IY+xX9fq0b2Tseg18BBKvIj2lWLTbHRtoDe
	 qPgfRuox4FBWBZsy33NWtnyPQ2bvSpuglpVC2Zsjwq3xaA74YTHtBdgSu993Z4jxSI8Kf
	 +6t6jH4g35zx2B7kfUf38RLm/gdu1HG9zZs87p07tvic9hkQ+0eCn/+PAVo8KrxB+yWpH
	 RikFlANX3ebVp7RlpFOrx0WuXJynmHhZd1j2PkPaAW2/b4XhvWiyd7ZDiPsZ5UtxT/YUy
	 Kir0S2whue/j7veNXzdeys4Zq69SrfDWcLenwjw5OcFkBzuBheQqPFG3/Q++J8kULHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=RS3JJibg;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830E8606A31A;
	Fri, 11 Dec 2026 12:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=RS3JJibg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Vc/R3ciplAb7UesDmkbA70cneaO4KZ+/l5BWqUBTFl4=; 
	b=RS3JJibgml86QhNEhNAu7Fn2pr9WzNtPatdUNCxHYfALhZLp26BrcgP7ulJBp4WZH5dNEVVRj2Z
	kLTJ0jYmb5jHHaexAjP7ySm0/J3cFawqGMtp2xKqDTdCcTiTh/UAnX+tcAxCPZsZYMo1cF/a2LRX5
	tnHKhQDyilB/Fiy3fedjgQqeJI3TCnjyHaBTbFBhoxO6t6Ym2Xggbvgikgmo1/kUVLcGkc1u/Jw2x
	SknZIwZP3m2kDXJJOgNxxomuC6ZdElGJuyNnNunH15saQpcRsubwf7DdqNCt+AUSqAuUtbRkm0EM/
	Y7ug1QBiDEa/qeukgLEd/P68+jrIl0NeSvJQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzbX-000000082nc-3kT9;
	Fri, 11 Dec 2026 20:20:05 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:20:03 +0800
Date: Fri, 11 Dec 2026 20:20:03 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] crypto: adiantum - Use the ChaCha library
Message-ID: <axvqcwZ1pokzWrhe@gondor.apana.org.au>
References: <20261202065022.46893-1-laveeshb@laveeshbansal.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202065022.46893-1-laveeshb@laveeshbansal.com>

On Tue, Dec 01, 2026 at 10:50:20PM -0800, Laveesh Bansal wrote:
> This series makes adiantum call the ChaCha library directly
> instead of going through a crypto_skcipher child.
> 
> This came out of a conversation on another patch:
> https://lore.kernel.org/all/20261127184407.GB1974@quark/
> 
> v1: https://lore.kernel.org/all/20261130055539.8278-1-laveeshb@laveeshbansal.com/
> v2: https://lore.kernel.org/all/20261201043945.50022-1-laveeshb@laveeshbansal.com/
> v3: https://lore.kernel.org/all/20261201080825.56171-1-laveeshb@laveeshbansal.com/
> 
> I used an LLM for research, the first draft, review and tests.
> I did the final code changes and reviews myself.
> 
> Changes in v4:
> I addressed feedback on v3.
> https://lore.kernel.org/all/20261202022124.GB2427638@google.com/
> https://lore.kernel.org/all/20261202023013.GC2427638@google.com/
> 
> Patch 1:
>  - Replaced the 145-byte test vectors with 175-byte ones.
>  - Sorted the vectors by length.
> 
> Patch 2:
>  - Added <linux/unaligned.h>.
>  - Updated adiantum_xchacha_init() to take only the 24-byte nonce
>    and start at stream position 0.
>  - Removed 'keylen' from adiantum_setkey().
>  - Added __aligned(sizeof(long)) to the bounce buffer in
>    adiantum_stream_xor().
>  - Moved the stream_len calculation under 'if (bulk_len)'.
>  - Declared 'state' inside the 'if (bulk_len)' block.
>  - Used the 'nrounds' argument directly in adiantum_setkey().
> 
> Changes in v3:
> I addressed feedback on v2.
> https://lore.kernel.org/all/20261201051752.GB7060@sol/
> 
>  - Dropped select CRYPTO_MANAGER and sorted the selects in Kconfig.
>  - Made 'iv' in adiantum_setkey() static const.
>  - Moved the stream cipher step under 'if (bulk_len)'; also used the
>    src and dst local variables there.
>  - Set .base.cra_reqsize in the skcipher_alg instead of calling
>    crypto_skcipher_set_reqsize() and moved setting tctx->nrounds
>    into adiantum_setkey().
>  - Wrote the two skcipher_alg structs instead of using a macro.
> 
> Changes in v2:
> I addressed feedback on v1.
> https://lore.kernel.org/all/20261130194303.GB16775@google.com/
> https://lore.kernel.org/all/20261130194012.GA16775@google.com/
> 
>  - Merged patches 2 and 3.
>  - Updated adiantum to not be a template. It registers two skcipher
>    algorithms -- adiantum(xchacha12,aes) and adiantum(xchacha20,aes).
>  - In-place requests under CONFIG_HIGHMEM map the memory only once.
>  - 'buf' is zeroized.
>  - Based on the current cryptodev master because the base in v1 --
>    commit 9fb9278d13dca -- is no longer in it.
> 
> Laveesh Bansal (2):
>   crypto: testmgr - Add Adiantum vectors with a partial last ChaCha
>     block
>   crypto: adiantum - Use the ChaCha library
> 
>  crypto/Kconfig    |   4 +-
>  crypto/adiantum.c | 415 +++++++++++++----------------
>  crypto/testmgr.h  | 656 ++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 836 insertions(+), 239 deletions(-)
> 
> 
> This series applies on top of the following:
>   - setkey: https://lore.kernel.org/all/20261125013553.94480-1-ebiggers@kernel.org/
>   - aeslib: https://lore.kernel.org/all/20261125032407.126634-1-ebiggers@kernel.org/
> 
> base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
> prerequisite-patch-id: 5268ec1436ad909487f950765a39a0cc6eac0c6a
> prerequisite-patch-id: 0edefdce5d51065803ab84e3492634dcb9e0e53e
> -- 
> 2.43.0

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
