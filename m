Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360488;
	b=Og2Sy/MQ9BVjYQsDJE9HtbKBetJ8WhgCuVTmsAqp1IO9+fEo5Rnn4b39koR0aloutF1i
	 dbQhOwlPOR7CNHmFmCLHnknnE0Ju81m/UEtDzNLP4q9j2pHi2gMA3/veYLUAd+c5sT6Vl
	 64qa+E8BHPh0mGTQDK9Yzyp9jKG4TPp6p8bTtC4rI2VMJD0DvaJTQHPMgYc4q6bLNPPPX
	 vFbwHi52ECbiX/M6sW2mgGtVxUVlT4FLwYODbBA3sw6fgmHN+cv9Eb4ApI38VLaOA/RzX
	 Ef/laTf7+M1wsNPavee04rMX91BvKaUhm1NsOTanTIH3iZ2twkNSyLBKq9G/MPH73ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360488;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=t3TR4WKxQNbfA4e4EB7fFhVxWyV76UtnaoGYlAE5wJU=;
	b=T8PUVL9A9jrA8URbPd/4m2ygteof4fdC3k+TjvnpqE/lfR8hUg9UtFmpq5gs+Zi9b08F
	 73Lt0zw7o5c3E3an2F7r6duQNg0NFwP6mYnO3TTd+jl3IWgudGsgGvaSAAFrZ8AK+KyXS
	 5O+IW6x0JQ5pzoQbT9/8iqJ7ChEakdO/DzXiwBTvaATGPnuwm8U0SCiECze8VnjIq63Lg
	 dc0ZXQQGe3SqE4wWSO8PkyzLo3CgXPL/PAZnJBvipufoffJ2YBv5pQdPaGLgkhSxJ+Dmg
	 jy+zesyj+Mxxwlo6nQwBxKdvJJbDLNqAQASxQvpAE90pjCNl8STCiPJFg9TU9xQQZIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=XRwO4ps2;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F81606A322;
	Fri,  4 Dec 2026 05:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F81606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=XRwO4ps2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=t3TR4WKxQNbfA4e4EB7fFhVxWyV76UtnaoGYlAE5wJU=; 
	b=XRwO4ps2cAISo5SXGXVGSRbrKsPkZ2VCHsP+oWAR2r5rwM+S40G16R6+sReGJ81sGSqPOUvy1IL
	ZCaUDWGK+GQyKvhQqwEaYTLSN3GGMQ2JI93EQ3JiOo5W0ZVNsIPcbPUewjHMzQQ4lOcfPIs5NsyI9
	5eY3WwRyD03VtezkP11DKHnB9rzWenFRoyIweShzlJRetsE2jc7z9rSldsZPXswX53QK/KedGdZJY
	R3Ro8vKQ6yMqBLy6ohwJy9gWzWO3o/rrksuusJ5VIxZ11tLMHijDEQhadjPDy8pLGCPELjOXF2gJg
	PJUto6sPwqAzgj7izGEEFF4JPpGyla198g4Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZLQ9-00000005EGn-3KUK;
	Fri, 04 Dec 2026 13:01:22 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 13:01:21 +0800
Date: Fri, 4 Dec 2026 13:01:21 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: pcrypt - Refuse to wrap a pcrypt instance
Message-ID: <axJJITX7dR0FcMLc@gondor.apana.org.au>
References: <20261124132443.3666372-1-antonio@mandelbit.com>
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
In-Reply-To: <20261124132443.3666372-1-antonio@mandelbit.com>

On Tue, Nov 24, 2026 at 02:24:41PM +0100, Antonio Quartulli wrote:
> A pcrypt instance keeps the cra_name of the algorithm it wraps. When
> pcrypt is requested with a generic inner name, the new instance cannot
> be found by the requested name, so the request is retried and the next
> instance wraps the previous one, now the highest-priority match. Each
> retry adds a nesting level until the driver name overflows.
> 
> Nesting pcrypt is pointless, so refuse it.
> 
> Fixes: 5068c7a883d1 ("crypto: pcrypt - Add pcrypt crypto parallelization wrapper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
> ---
> Found while enabling pcrypt for rfc7539(chacha20,poly1305) on 6.18: an
> AF_ALG bind of "pcrypt(rfc7539(chacha20,poly1305))" left 11 nested
> instances and failed with -ENAMETOOLONG. On v7.4-rc4 the same happens
> through crypto_user: each CRYPTO_MSG_NEWALG for that name adds a level.
> With this patch only one instance is created.
> 
>  crypto/pcrypt.c | 9 +++++++++
>  1 file changed, 9 insertions(+)

I think this just papers over the symptom.  The real bug is the
inability to locate the newly created algorithm with the name.

Perhaps another way to fix this would be to sanity-check the
generated algorithm name before registering it, ensuring that it
can actually be found using the supplied name.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
