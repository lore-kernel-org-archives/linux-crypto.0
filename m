Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991917;
	b=KBdEvM3kQXo2C8rzkaM6HeZqnpbHqmqIFOCMiTSHOFuVHPZiXJfRlwhZ6EAZWZq74a8X
	 g3XeEtgfQj9jX7AS1Lf9R1vvaFum6GF74q0V4+ME6MdIeWdUwAFbHWhVkqOqwZUxobPZN
	 XGvI6QK2l0tqN5KZb083Eph46u7JQELRNv28lGeEgHOZ6sKvqrFuaQUgbe2k9XG/ThBsL
	 Be+sOgnJnIJdznytIgmaijsom2dpyE0zbbUeoUThKW5ON+0tahwonDLSgNu0oU/BHNEOP
	 PizYcCmJvfmU8p0XN5d3DdCRBv/7CXPfhOQOmKHu00rXr/3R3Ila8dlmjK1CYf8pCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991917;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HsmdkdIT2BzKEIgw9lBjRfXWfkJ/dQ9pAfqB+EMUsc8=;
	b=fPLG7Lrsu8B7b0W60RYQzNJ4x8ERtBzfQi3x+Uur9ORGJqJCSpf2vwkf3wn0TsF2Q2Um
	 eZ+HVqlEcNsQsAKPsW7k//HFB867UfY2RtMtb/LgD/2QsZYhpKSzvqJxvjmV63Yohq+6P
	 QpGqjybH2BdkBnJ3ORlOpsyqUq4De50K+h8M4kZeoR4lXXsBtkPJ77lPT+gt7g+TiMLr2
	 1kUeK5b4LMa0o/UrILiTjZEvXdyGq+Hi3y6SwCXPhcyLpHZxUrl7x5EqCuM6CbuXPBmK7
	 wKZrDfYDN9Eeiq2InOblDRJP0zveKc7SyX+RivwREVbAivunL0z5irNij2HQZAaIqGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=EhPQpRMz;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEED606A329
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=EhPQpRMz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=HsmdkdIT2BzKEIgw9lBjRfXWfkJ/dQ9pAfqB+EMUsc8=; 
	b=EhPQpRMzdQ76WBwPiL/gxL1qNur28r3Y8IUPRf7MfxxxRSjkDhbn2dPsmdf/c6ffxSFwvw2cYyO
	Vl49ZLLJRlos5FigtJYFZkEhLkYUOTD91IkqxgZc2zP3x3knO/rJ5rz2jwKaG7ciw0ftk1SQcYkBr
	0TWEcV8dIJrqY++Ysyuodhb4gXWp8YQHn8NkcpFxI9DjVGlsI+5N8xg4UqlUathz69qgoV21n9tK/
	8ei04s8dZSwme0JZoBSwZCbiFWB2fmZ5KzNkKgNrPGzo+rth2WOmwjpQn6aR2gGl7/MmXN9S3LyAO
	ExL2RKxgBbDs74ef1kCaIc4pfFDJkETOe+Xg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzgX-000000082y9-0cNH;
	Fri, 11 Dec 2026 20:25:14 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:25:13 +0800
Date: Fri, 11 Dec 2026 20:25:13 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: padlock-sha - Remove driver
Message-ID: <axvrqc388GzuyLHt@gondor.apana.org.au>
References: <20261204035955.2105169-1-ebiggers@kernel.org>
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
In-Reply-To: <20261204035955.2105169-1-ebiggers@kernel.org>

On Fri, Dec 04, 2026 at 03:59:55AM +0000, Eric Biggers wrote:
> Remove the padlock-sha driver.  It supports only very old and rare CPUs
> (only VIA C7 and VIA Nano; the newer Zhaoxin CPUs are handled by
> lib/crypto/ instead), the C7 variants hardly even use the hardware
> (updates go through the fallback), and there are no reports of anyone
> using or testing it on the still-supported CPUs in years.
> 
> Based on code analysis, it's also been broken since commit 63dc06cd12f9
> ("crypto: padlock-sha - Use API partial block handling") in v6.16:
> 
> - padlock_sha_import() corrupts the SHA-1 state->state[4] on 32-bit
>   kernels (which is the only mode VIA C7 supports).  That causes
>   incorrect hash values to be calculated.  This also makes the hmac
>   template produce incorrect hmac values, as the hmac template relies on
>   the import method functioning correctly.
> 
> - Hashing >= 2 GiB also produces incorrect hash values in several cases
>   due to integer overflows and/or state->count corruption.
> 
> That commit also made the Nano update functions run REP XSHA1/XSHA256
> directly on the state in shash_desc.  That's concerning, since the
> driver has a comment that says the VIA PadLock microcode needs a
> 128-byte buffer.  It's possible that state->count is now corrupted on
> every update.  Or maybe not; we can't know, since the code seems to be
> untested and no proper hardware docs are available.
> 
> Also, all four REP XSHA1/XSHA256 inline assembly blocks have incorrect
> asm constraints.  So this driver compiling correctly also depends on
> compiler internal implementation details that may change.
> 
> Let's just remove this driver.  It does not provide any value anymore.
> Even for the few people still running Linux on an old VIA system, this
> driver is far more likely to cause problems than have any benefit.  The
> very same algorithms (SHA-1 and SHA-256) already have well-tested
> generic and SSSE3 implementations which will be used instead (and for
> most in-kernel users, those are what was already being used anyway).
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  Documentation/crypto/api-samples.rst |   2 +-
>  drivers/crypto/Kconfig               |  14 -
>  drivers/crypto/Makefile              |   1 -
>  drivers/crypto/padlock-sha.c         | 395 ---------------------------
>  4 files changed, 1 insertion(+), 411 deletions(-)
>  delete mode 100644 drivers/crypto/padlock-sha.c

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
