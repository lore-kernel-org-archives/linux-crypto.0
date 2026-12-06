Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523093;
	b=oXIG9LOYA+zYYPAeJHgOM92OiOr/Wgn7dwPFY4nRb9WuzX/ZOIXvAv3j4bVe2XikKjYj
	 BLwHZebcM9mfE4zBwsuv5vYAzKRM8W4iuyXnVUGmaAT7O5l9U85VcL7gQRCGKcOiD7d43
	 49PAc2buf5BG7WBwmjRs9q87ph6FiYE/OZWIt4qKJjRu+56/p+L9d9PzxTLa0fMgID/k6
	 FG+2OP5cIiieSG+PLR08sDN95xllzZkonNyb9rZ+hhRs+ewQn/OQ0KlvKKBDTYn+v/DCm
	 tOiLOkmEgE5VNlUQBG7KDpzVrVpA9Y59NZL53YGwVBhyDyYsSYbksdzmk4jiTuQM+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523093;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IlmLRoFijOBAcjhWjfcfW556MOTqlW5JWAfZVTVIG1g=;
	b=EhJQg3F3hsI5aPBNZyawmpVrw7bopUaq9VSRsPlzFQSPQ+X/CLy2kDVrw0JGhqN2g20d
	 RO5W5U15Rg9Q2G1haDSUzRO9tKVDKM/5WW9MMIIOgIkd9qjSjczs5S8MQuCUfw18mgtmY
	 SwyVwxKfIBxsbud0S5NhGs6hzQt8aVET+Bwp//Klvl934DL0f32vCwJ9VOY+BWO2o2Njx
	 BHZiHD3UOBib6R5Iegxa1c1amHLNtx4KV7zuKtvaXUsXd4tn6dbxZYCEIc8Timm6OBpAC
	 CL1ME41lSeBjTvB0x/XzKNw06h9ZehWXh76xxFzvCZMMmS2wARNyPpIwuqnXTEx4lTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmyYwcZ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC3A606A31F
	for <linux-crypto@vger.kernel.org>; Sun,  6 Dec 2026 02:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmyYwcZ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030391F0092B;
	Sun,  6 Dec 2026 02:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796523093;
	bh=IlmLRoFijOBAcjhWjfcfW556MOTqlW5JWAfZVTVIG1g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YmyYwcZ9FbkCo0XQKNm+Mfh+g5dCzgn/jUOonl9oyXqpnR4OvRkfVC0w8u7eePsq/
	 JqOPvHcaALYO2AbZL6DuLoVOlxstjJLdZmkJx18r18H+ETaKAOWwseHwNzpjDASKZb
	 6+O5nP4BJen5JHB7On8uTjnHrZTp/bcD6aCVauPYXrxo/R4gvAMM7ufeuNqUn8Aijs
	 ziUwPwtSyxUEHjfOfv9YLs/FicVpVnYRbmBqZqVoogIyOnrxR3HeEkhp/Ot36TPQR6
	 wQAiEEyq8uH5bdhIGTgJDw5aQwoiHwzhtpMcYPzyqgW+jeuiSkv3YCnBrbjUllv/FR
	 VoHACYofs9Mqg==
Date: Sat, 5 Dec 2026 18:11:31 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH 0/2] lib/crypto: gf128mul: Remove 64 KiB table support
Message-ID: <20261206021131.GD362402@quark>
References: <20261203201152.76224-1-ebiggers@kernel.org>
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
In-Reply-To: <20261203201152.76224-1-ebiggers@kernel.org>

On Thu, Dec 03, 2026 at 12:11:50PM -0800, Eric Biggers wrote:
> This series is targeting libcrypto-next.
> 
> This series removes the support for massive 64 KiB multiplication tables
> from the gf128mul module.  To do so, it updates lrw.c to use a more
> lightweight (and faster in practice) field multiplication method.
> 
> Eric Biggers (2):
>   crypto: lrw - Implement field multiplication without gf128mul_64k
>   lib/crypto: gf128mul: Remove unused 64k bbe table functions
> 
>  crypto/Kconfig            |  1 -
>  crypto/lrw.c              | 90 +++++++++++++++++++--------------------
>  include/crypto/gf128mul.h | 17 --------
>  lib/crypto/gf128mul.c     | 90 ---------------------------------------
>  4 files changed, 44 insertions(+), 154 deletions(-)
> 
> 
> base-commit: 7845a3cc6e006f849ff882737afbd46584168eac

Applied to
https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git/log/?h=libcrypto-next

- Eric
