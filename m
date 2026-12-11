Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992139;
	b=fwhNZqPsNMoDbscyJ+AsuIgyGClq9pl9ip+ph1Ekb7qbIyjVRg/x+mHlMVMPZyMmK2+p
	 6oFYG48ae09oPkoH1hgz6Qy96L/HPKcmeXEyOofMfga+lNU1MOBrd/DZWt+OJW8+GA8A/
	 fDzDA4sn7w0IDNJvg5tbKc84Sg5C0wJE22qYgVjgOGGaWtVQhk+GvqrSL18e5/tcgiD7i
	 9Bt6FLMgtNhmU+D9X1heb7X+aPuPfZbrDptwW7h9oBg1e8xNiU2cVbWOB3oEGhJ6xzCf3
	 z6TvUP65un7rQXzx835a1VbJNsP4Tneb9iXjZtUl3yifrMycjBzZKClbWjz1RmEIIHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992139;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cPd2tq28enOkKTMYYlfcMFpvaOIfnFu+nzljspLJjIQ=;
	b=i+OfzW7qURViwh28BQqhnJ2ADjVxoLTzzEq4DVOO5bSXnWUxWoSmdP/K/qdLNAsxAYWW
	 vqL5I3NLV2He9k96MtQOM36xeialif/YmbN8aaIQiwSB28aS6Z13IP0AxNm6hlQXpGVdq
	 wbc0VqjUHpVOIS7ITCfgqmlCUuQKU0qf9qpQtDfjczhh1au6iC5wbbn0EwkfoIPrHsCne
	 dIna2UPeX3MznM6uynIAqpZdbFEub4O+dcqziiRIOBBrJQKxR4TogXiuKN0eIWtjfRS8S
	 DXEhIq8/LJr+xT8Sa38e/jB2xJh7fMYg8XMz5WHR/16Tndcl+u21WFYh5/3RWcx68Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=ZiGvBmdg;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8BD606A325
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E8BD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=ZiGvBmdg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=cPd2tq28enOkKTMYYlfcMFpvaOIfnFu+nzljspLJjIQ=; 
	b=ZiGvBmdglevN3sgjRhbJGJ0GOHyZGspVF3BH6uV8xXp5ADxI74tYzyF/DOcQdl1m1X4XaX+DrY5
	+eqqvtLHnq1oZfMgoUlJJkklMHFiO81fOIXMSRKvBnOPQaeEOmKqSRnEBJ9UudGE2xhzqV7H+n54S
	+FEB0fm+q91owz7DMIRnNPdkrdFMOj0v61tY+tmS6cBubx6dfl3/ZEmlA3wIBAH34x31XCcLwWlc8
	t2yxVbMeiTwiMr8yX60RyyXwFCHkWYcrgb7gXYqWk8VlQ0SD0xJ61sVx/iacUYxFiI6MOWo7XTweR
	iMXLp9Vqyg2Gm32+IJbLpMfvLz8OhqZwIeEg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzk3-0000000834w-1GTb;
	Fri, 11 Dec 2026 20:28:52 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:28:51 +0800
Date: Fri, 11 Dec 2026 20:28:51 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	"David S. Miller" <davem@davemloft.net>,
	Wang Jinchao <wangjinchao@xfusion.com>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH v2 0/2] crypto: pcrypt - Make sure the instance can be
 found by the requested name
Message-ID: <axvsg9bDXYPfwv_W@gondor.apana.org.au>
References: <20261204223734.4111964-1-antonio@mandelbit.com>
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
In-Reply-To: <20261204223734.4111964-1-antonio@mandelbit.com>

On Fri, Dec 04, 2026 at 11:37:31PM +0100, Antonio Quartulli wrote:
> v1 refused to wrap a pcrypt instance. As Herbert suggested, patch 1
> instead refuses to create an instance that cannot be found under the
> requested name. pcrypt keeps the inner cra_name, so this means the inner
> algorithm must be named by its driver name.
> 
> This can break existing setups, so please decide whether that is
> acceptable. Requesting pcrypt with a generic inner name, e.g.
> pcrypt(rfc4106(gcm(aes))), has always returned an error (-EAGAIN, or
> -ENAMETOOLONG once nesting overflows the name), but as a side effect it
> registered a pcrypt instance, which later allocations by the generic name
> pick up by priority. Setups may rely on that despite the error. With
> patch 1 such requests fail with -EINVAL and register nothing, so those
> setups silently stop using pcrypt.
> 
> The only in-tree example is the setup in tcrypt_speed_compare.py. Under
> virtme-ng on v7.4-rc4, its mode 211 run benchmarks
> pcrypt(rfc4106-gcm-aes-lib) before patch 1 and rfc4106-gcm-aes-lib after.
> Patch 2 makes it wrap the driver name.
> 
> If generic names should keep working, an alternative is to name the
> instance after the request (driver name pcrypt(rfc4106(gcm(aes)))) so the
> lookup finds it, at the cost of the driver name no longer identifying the
> inner implementation.
> 
> Tested on v7.4-rc4 with virtme-ng: generic-name requests through
> crypto_user NEWALG and AF_ALG fail with -EINVAL and register nothing
> (before: one more nesting level per NEWALG); driver-name requests work
> as before and pass the selftests; a generic-name request with a pcrypt
> instance present no longer nests.
> 
> v1: https://lore.kernel.org/linux-crypto/20261124132443.3666372-1-antonio@mandelbit.com/
> 
> Antonio Quartulli (2):
>   crypto: pcrypt - Make sure the instance can be found by the requested
>     name
>   crypto: tcrypt - Wrap the driver name in the pcrypt speed example
> 
>  crypto/pcrypt.c                             | 17 ++++++++++++++---
>  tools/crypto/tcrypt/tcrypt_speed_compare.py | 13 +++++++++++--
>  2 files changed, 25 insertions(+), 5 deletions(-)
> 
> -- 
> 2.56.1

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
