Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509814;
	b=oIq+mf9tUrW0MpX2wx+qZBQZBZIoOd5W8hd3JFtBJXJO+WecFoMxhQnoZVHUfEhIlr9x
	 iAMAx3r87dOTvkFPdG2wlwYkuhJx1YdSEyn76HUcIsIoJLPWxHd2flaoXLihj4BrY8vgJ
	 jbZ4dmJG9M3D1QTrX5zLMBo5mygm0ue4mtj3pKw4WM0jFE0QqNGM6mBTkfLGBt2Ayuu/V
	 YBf48Qd/aFhAk1K6wyGOKmlj1EqwTQXAyqo9Lcs4pLIDo47Uj87ht8bnzxX1A3utD58T3
	 JyRiXLQKbG5IbMbKDNO5VElP52dpJPXTqMYQLuNwvJV/DJgcl/g0VxpEe6ke8NrTepA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509814;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=m5Bby6c55xqekWd3elIhkUda9qoVdSwYV614BXPswWE=;
	b=LErKUQpoiBvvfOPAyXgUF0LMbV6koen28G3CmO6oIJRUws/VAZs9L4aG1XUPpI+/MZlD
	 n/9dBao6Hc9XeoLAah1k79FEhK3Pva7j7nR13JpLT7lzUc9Sk93V8IWs1z81syPfD6sXh
	 6i09bSItkubBRJ/pM39dMfXn4islUnjnMwAbX9SYp0qL7H5Uh+MrbTsMyB4EWj2D8DnKO
	 l+ORFb9/6LWBzHcU8V6D0b9pK/IJfK+oB9UCIj7qBTs1F0h1NyHKOF2i+/q6kxlNv7tFB
	 V7u4xgB/p84C10c0lSXHZ9bbqfVjGjUSuMUwoYKdYA+jelJtyiUytWsqMo0U7eyxaZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=JAzck9J9;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15AA606A337
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 12:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15AA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=JAzck9J9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=m5Bby6c55xqekWd3elIhkUda9qoVdSwYV614BXPswWE=; 
	b=JAzck9J9E/ZPPHBp0L0d1oIqwwIlLCVVCv71sL7qo5l8i2JOIvn2Xf5VV0FvRxiQ6sbQgH8qMxg
	bgKZXWBOtdWx26mcuTjo+52UGRa9XXmTo0FheHlrHcOIimUBPkzPzJdttOR11y7UyiUHJvcxajrrX
	QgrH+AZpqwOatXGsi5fKi+GM0ev2jZDwXZ7Qu760rX7v35q5e09/2lN+CgiCAlq7PWR4aAynd3TNR
	/Bu0rPFpw0T8dcpr8gIu9+JJJ2beMClo1VbuRtANfhc5IsE3Vpbm0wleMUVz00EFU6Es9aEG+dKj2
	yGnctQDbTyDyA6FMxpf1/ESA0ALbvSaqtJXw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAPi-0000000AK7g-1A6C;
	Thu, 17 Dec 2026 20:16:51 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:16:50 +0800
Date: Thu, 17 Dec 2026 20:16:50 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Declan Murphy <declan.murphy@intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	Daniele Alessandrelli <daniele.alessandrelli@gmail.com>,
	"open list:CRYPTO API" <linux-crypto@vger.kernel.org>
Subject: Re: [PATCH] crypto: keembay - unmap the data buffer on error in
 ocs_hcu_digest()
Message-ID: <ayPSsg0hJ9Fqbe5E@gondor.apana.org.au>
References: <20261211130721.54070-2-fourier.thomas@gmail.com>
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
In-Reply-To: <20261211130721.54070-2-fourier.thomas@gmail.com>

On Fri, Dec 11, 2026 at 02:06:58PM +0100, Thomas Fourier wrote:
> ocs_hcu_digest() returns as soon as ocs_hcu_wait_and_disable_irq()
> fails (interrupted wait or HCU error) without unmapping the data buffer
> mapped with dma_map_single().
> 
> Unmap the buffer before checking the wait result.
> 
> Fixes: ae832e329a8d ("crypto: keembay-ocs-hcu - Add HMAC support")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
>  drivers/crypto/intel/keembay/ocs-hcu.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
