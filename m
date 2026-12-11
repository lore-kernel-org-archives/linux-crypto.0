Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991823;
	b=hozs0eE7CC/bLxdtNrXcojFAJmTr4QJjH+gTa4XKpOwx0gFZXNrzAz4BVwGGD1pMtmQZ
	 Br+a0IGy4HBnB0ZxXxZVqlfKpo8K9zjRgLSlxVcH3wh5Ow7WtM/sEhnw67O4vbNhNgmxw
	 vH0mLhKmRy+w2yknEW1rNIMp8wlaiBOyVulk01fKfX9fhNz7lPKzeME3q39GMoBizYSvc
	 sWKQFBsdYULOJpfGce2dTw8rdooG9SNOy/e6wjo97J8pZWHTvuLYQ26SOwW0/zLJFOhdC
	 DzbvRZa2f9D8RHE4wouXrMm+GUNloPOF5l95reNyzKSWcqv4m5vjUmXD8uuV0U+c15w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991823;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Q65p9NuabVYKLs+A9bmlUBsFSB+rodNg2JgupHGrB8M=;
	b=1n7mElsCKmHSscOm8eQVn3NbUPgUdfE1LdgWrVfDpwiuwkSOEBGBxtglhvoZ5qNhpkXC
	 Rlg9oZmKggr3/a+psxQa0t5ANoV6vmyph8gmyI9Yk0dNpluGtIaTxkKuvN9GtJ4zxi3hE
	 EkXkJ7J8ITQMvWHMs0o7A5WIKqKS3oPJHP0ibO+DcK5QteWb+mlE9pYpmEaFlQDINSF1e
	 sezqJiFLyxTMzc1IIV8q3eyGdjHWNqe3Vjqcn5P8txC2cY2o8/AzOz/NNfreMk9L6KOos
	 IS+IfWwBpCHFkrX69h+4nZAsUmp6ZRZBcinzL4mMA2us8hCXSdZ3SVr78SvHUjEGl7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b="nT/M8pMB";
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53587606A32D;
	Fri, 11 Dec 2026 12:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53587606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=nT/M8pMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Q65p9NuabVYKLs+A9bmlUBsFSB+rodNg2JgupHGrB8M=; 
	b=nT/M8pMBfSZUsayZcT94893KC9eZCI9+QEIkye99Npt7BIPUUZL7BqotP1NvRJECWWLdlGpVwD2
	cEHK1qO80W2g25v4pWJ/Jdb3tgN6/oX1wAzCeU1ptdriQDwLNBP+cIp0CL/vXmrhIUgxCFLsGOF9F
	HMiQecWZf4kl3EZVdUuuKw1k5nDxqkzSfUIDIEJhpAgT0BAv7vJcRNn2ai2VffjK76exSud3BMqa3
	OTcOZhCmgj03aw3Jn0qkp+ZG4Z3SJsbL5JdV5dMr1KHHVGgmeXkb4Bzcv/ZDT4jsLryIBjOdDAJSY
	qo+mTfm3coYIbq3RNBWOIKkoWylGVDqPqSrg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzf1-000000082sb-3YZt;
	Fri, 11 Dec 2026 20:23:40 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:23:39 +0800
Date: Fri, 11 Dec 2026 20:23:39 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Thomas Huth <thuth@redhat.com>
Cc: linux-crypto@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/4] crypto: fips - Add back the lost key length
 checks to the hmac(sha*) algorithms
Message-ID: <axvrS4Z-2w7Dt4oi@gondor.apana.org.au>
References: <20261203093316.97847-1-thuth@redhat.com>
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
In-Reply-To: <20261203093316.97847-1-thuth@redhat.com>

On Thu, Dec 03, 2026 at 10:33:12AM +0100, Thomas Huth wrote:
> The generic code in hmac_setkey() in crypto/hmac.c correctly rejects
> keys with less than 112 bits in FIPS-compliance mode. However, this
> check got lost when the hmac(sha*) algorithms were implemented via
> the crypto library.
> 
> We noticed this behavioral change after backporting the corresponding
> commits to an older kernel branch: One of our downstream tests checks
> whether setting key length with less than 112 bits works in fips_enabled
> mode, and this test started failing. Thus let's restore the same behavior
> from kernel v6.16 and earlier by adding the key length check to the
> crypto/sha*.c files, too.
> 
> Note: Please don't backport these patches to any kernel before 6.19, see:
> https://lore.kernel.org/linux-crypto/20261201202148.GA501764@google.com/
> 
> v2:
> - Moved the helper in the first patch out of the #ifdef and removed
>   superfluous macro
> - Reworked patch descriptions and added notes to not backport this
>   to the 6.18 stable trees
> 
> Thomas Huth (4):
>   crypto: fips - Add a wrapper function for checking the HMAC key length
>   crypto: fips - Add back the lost key length check to the hmac(sha1)
>     algorithm
>   crypto: fips - Add back the lost key length check to the hmac(sha256)
>     algorithm
>   crypto: fips - Add back the lost key length check to the hmac(sha512)
>     algorithm
> 
>  crypto/hmac.c        | 4 ++--
>  crypto/sha1.c        | 4 ++++
>  crypto/sha256.c      | 7 +++++++
>  crypto/sha512.c      | 7 +++++++
>  include/linux/fips.h | 7 +++++++
>  5 files changed, 27 insertions(+), 2 deletions(-)
> 
> -- 
> 2.56.1

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
