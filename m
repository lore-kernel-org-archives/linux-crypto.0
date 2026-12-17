Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488367;
	b=y+0oH1foEukCWPt0C+j+rLcq3KKdR2GdBZKLcWHfQTB7V5iH/KdVdZQEpLAiUkDGILb7
	 MWRSoQgDBmWP4i7jxLVPfabS3wA2OysA9xqrC4BpAS8wtLLQwjmmZpY8As5+yTVcjiK3C
	 8csPQOilve3S1LX+rGbXwRt6AAsay7LoIjR10xllbVlETPrOtE4XdlaK64zl3+cUq8nnj
	 5vpBvgAeZXfvXBLjSOBOn0qL0U+eX3pyRp17cPtRanEZ5uKlcapBTdfVuHfOrZN8ayR7c
	 6p+raa6J/A/lVppQiQetTBk88Z3fOlgydEld/D6gG36gwL/6Ksg8gWOfHLtb1lVEGXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488367;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qJWNJuQb9XHB5O+gGiMXh1MrNNUUd4OjFVLz1rb4I3k=;
	b=NXrp59nOwG6TI3eu7/xkqD0zqmOTXtf5WCPKiBZWFC4nW4poKVv/QJ19KeiXe8OmnK4g
	 kk6fVCyHknLZMb+2H+4p5U2VHBHN4bsBXRVP9fxFa86/nYPE8P0djpWjZMbkRkXO8uNhA
	 hv/IKS2KGZes8RufVyaYl3+nO0pBvYU87AzNdEpmXecdDT6XUKNQS8eKCtAryO6cZ226C
	 mpbvm5c7HmHyF5FUhnVKMMSX7F6ty+4AexhMV+7ygbRje3zdoiQU7aidnbo/i6wuU4Foe
	 pAgxQJt+1ITYSKpT9ojdEEL3nK6vSxU1G83d2U0KV9xqCYVsZXOer4EU0Gym34IOnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KVlEYOus;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374CA606A31D;
	Thu, 17 Dec 2026 06:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KVlEYOus
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=qJWNJuQb9XHB5O+gGiMXh1MrNNUUd4OjFVLz1rb4I3k=; 
	b=KVlEYOusp21dJ8elhO8wBtRnVrX53R7OCvh53GXe+9HZR+4sP6qtkZMZgiLF9X6OFP0GLnYhu/f
	SjfPb02kAmX0ZweeiJRRTUjyRkUqPaZEy2arUaKKbZKz3KdFfhjCAgsoY6x/Q5HveFzg5Ly5Y4z9T
	oE53rpMjU40IrLne5brTYfBWP/Xd8av5dUwf4GrSrflVCipcatzga6hzE9BmubBqKv1VL6kinILnk
	Px6uFYAyGeT96keH0K1bnmYHntveg4aEJZpF5vm8a+NJJFfePqj1PuPhInTZt/3Q9js+D8mLANITx
	As50FAfhA4AbX478IFSbOMoxvP4n0PqA/f8A==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe4pl-0000000ACpf-0vIG;
	Thu, 17 Dec 2026 14:19:22 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 14:19:21 +0800
Date: Thu, 17 Dec 2026 14:19:21 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Guicai Ma <maguicai@kylinos.cn>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] crypto: af_alg - set ctx->more while sendmsg is in
 progress
Message-ID: <ayN-6ZXLpfkcHIUp@gondor.apana.org.au>
References: <20261207133609.1453470-1-maguicai@kylinos.cn>
 <20261207133609.1453470-2-maguicai@kylinos.cn>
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
In-Reply-To: <20261207133609.1453470-2-maguicai@kylinos.cn>

On Mon, Dec 07, 2026 at 09:36:08PM +0800, Guicai Ma wrote:
>
> diff --git a/crypto/af_alg.c b/crypto/af_alg.c
> index 097e20abc9871..6d08c0bb677a2 100644
> --- a/crypto/af_alg.c
> +++ b/crypto/af_alg.c
> @@ -1020,6 +1020,8 @@ int af_alg_sendmsg(struct socket *sock, struct msghdr *msg, size_t size,
>  			current->comm);
>  	}
>  	ctx->init = true;
> +	if (size)
> +		ctx->more = true;

Will this cause ctx->more to be set in case of an error?

I don't think we should do that.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
