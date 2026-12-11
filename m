Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991803;
	b=tf3VWGUTT3U+O/CIwx8Ua9OlMN1RUFPhW1UwHtuIyaUay/b65PQYJyoGeCgaPLq4v1/6
	 m4k19bKJQ2j9+IsUdPpF/OJkxnJC/qGFq0hTegcddttlN7Gvo+wOBs5JBLhbYrg2zk7jW
	 qsAwmmU5ylNyVoaajkvhxnAi/5wX2n81Gy/99vKhqZwITs4HWfnitlgQb8uimAW3kO5sI
	 jTKLnbxq5NSZ8Fi93BfRLASDosOgtVBxUqLGldOQrJY31EegCaGf76qGBU/1VPZ582Xmc
	 aWT2P9enVW5RvMrndZz4M9J2NnoZ7CqAp4fRCl5Jb6uiuu/zW8F9SgWdahio0Bac9ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991803;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IQXm7ezzMod0y+SaVMziu8jQAeJTh0+/5SQcNajeMBE=;
	b=m1obhJKF8g8XU0TwDKT7aHdhYZ4bbwEd97iqGZAqHbXea6TAziQN6waecXPUt1G7jWYQ
	 vx+XALsEyzTVfsdbFmNtXR2DKaNmtZR4hxi/QgGsb6o6OmzAxU1Q5qoAZ8UKMq5XPjgnA
	 rf7JWbSu0zvp3Yk2wEv15qUnEhdJAFy/6MOYAzSOX197hhwofmz627MOmYqD96u/8K/4J
	 iJmRA3cQNbiuEGPQMWeJ7eKCHdeP6kskB0PHDcaKLuWTF2FkdWEJdqg6nfYbnM6Pv1FhO
	 dYfKAJGrnPJJlkULTuqhYvD9qu/YeVZBqwi/j1fyDSWswKCDEp2mpw6b++fUbIewpHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=qFIenysN;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D4C606A325
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D4C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=qFIenysN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=IQXm7ezzMod0y+SaVMziu8jQAeJTh0+/5SQcNajeMBE=; 
	b=qFIenysNULxusVNVFYQsnS5bPJrk1jE7bxMHtwWoJKxQglrDHeUqYaoDnnRFo2IoEbpaFGuJtg4
	cHctGI1SxLDhuvU8afMP2QWWRRcxhoYmgIMVP0itMk3D4Yyd8PYldHUDvXB1gNQsxvQMXuvfkGwjP
	PoFXXtcsl0ap+TBtnEAcJUQ1e/TZUHXfmhDmdc0lWS8Halx6K9yX3EzDgiooa4pMvFmdcYVwFophR
	I1fzltsGhEuX2ge4CQ/4uoDc+5e01JjWu36ieYdntHk6t/62YWnltVp2O3qEEIr1VUMGNDmUW+n1g
	0XyXM3JchjOrl+N+adlxottLNIn89vsIXs4Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzeh-000000082s5-1bSI;
	Fri, 11 Dec 2026 20:23:20 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:23:19 +0800
Date: Fri, 11 Dec 2026 20:23:19 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, Danny Tsen <dtsen@linux.ibm.com>
Subject: Re: [PATCH 0/5] crypto: Remove crypto_simd and clean up cryptd
Message-ID: <axvrNxj5X_tJCEr7@gondor.apana.org.au>
References: <20261203080333.145409-1-ebiggers@kernel.org>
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
In-Reply-To: <20261203080333.145409-1-ebiggers@kernel.org>

On Thu, Dec 03, 2026 at 12:03:28AM -0800, Eric Biggers wrote:
> This series removes the crypto_simd module, which is no longer used.
> 
> This makes some functionality in cryptd unused, so remove that
> functionality too.
> 
> Patch 5 is an additional cleanup for cryptd.
> 
> Eric Biggers (5):
>   crypto: simd - Remove unused crypto_simd module
>   crypto: cryptd - Remove unused AEAD functions
>   crypto: cryptd - Remove pointless reference count
>   crypto: cryptd - Remove unused CRYPTO_ALG_INTERNAL support
>   crypto: cryptd - Remove pointless per-instance queue pointer
> 
>  crypto/Kconfig                                |   5 -
>  crypto/Makefile                               |   2 -
>  crypto/cryptd.c                               | 294 ++++--------------
>  crypto/simd.c                                 | 264 ----------------
>  .../crypto/marvell/octeontx/otx_cptvf_algs.c  |   1 -
>  .../marvell/octeontx2/otx2_cptvf_algs.c       |   1 -
>  include/crypto/cryptd.h                       |  39 ---
>  include/crypto/internal/simd.h                |   9 -
>  8 files changed, 66 insertions(+), 549 deletions(-)
>  delete mode 100644 crypto/simd.c
>  delete mode 100644 include/crypto/cryptd.h
> 
> 
> base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
> -- 
> 2.56.1

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
