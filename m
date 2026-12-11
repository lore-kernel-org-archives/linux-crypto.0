Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991890;
	b=UuOvfI4CU0hyovEu36hg6saiuodAB6+8PtevfEaQmVGOG+Ih9RGkMGDkTnBBc1ZzOWhu
	 BKw6GE/3aC7x74vTvapZ9mqAtl5aT3gOf31DqpIveOjjZmlMmmjv0q+iQkQnP4V335CMc
	 TjKfG9BXEtqpipXjtd4PlbJpb0w9OF1HZhjArvDbahOQuDvZd1nEClASkNBu8Tyva3Jp7
	 Io+AICoIxo6x/VeaohLTwvZTnpfEqTR4ANnsM2mXfmsK7/uznFjvCfqOf5E2nYoGyjui0
	 NoPpUd3mTRKvDTFZeNUmnYe6VgLKNv52yheS1RsUX06W51OXq15Ob9HO/SX/wT7cU3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991890;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZPasZtmAdPDWEwNBaOmmo0oNxHgWHJNemHlDFW6vGCE=;
	b=oYxy2WDvFVWnwDigvXnSgKUn3anJgkSSbuZINFYziudASMXBEfOiTzfmLdidzXJL0nZW
	 D2WNeowE5tKjqGZ9mIKnh7GHiygYi1mX5B4qyBu2Uha7XQ/muml5ysHKxYrZp9kgB6kMg
	 jdGabC01lGhF4XpdYaVMt0SF+EtgNFM3BhBhEvlqHwLLT6ZRePSt9y2yBprnmGg22OEYn
	 6mUZTQ2zh6V0nHmLHaJt1LNPpu0LxzC9uo4A4atjei/wkZRPgkucdBNb6bMuAYvB5ARLs
	 gWwh5+q3dr41rBqqC28jggfmP1Jxe9DHA/sMLg1QoSES1oJHwOz9pWxAV32G6xDdYvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DSVzp3KG;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04C5606A335;
	Fri, 11 Dec 2026 12:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E04C5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DSVzp3KG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=ZPasZtmAdPDWEwNBaOmmo0oNxHgWHJNemHlDFW6vGCE=; 
	b=DSVzp3KG4jPueqJOU5/pdsEzmunBVX6dAOVLmYkBUJppq3v1xloigQS1NgGTZHl6EOl84vIRr6t
	NqSfHur34i+PzDD4gUSiHJU/J5BKez2kSfwDBLS0mv+RHfY+pPr6lg92FBZ0281kmiuYfRtehalwa
	chglmVB2JMwXooMsepFB4PBGUN2WNOZfPAYmDwvK4A5NAVheHr/HD4xpZhNc1LcUfbUCH1w1if1jy
	NGTbF4yISbqHF8eBEdtPMBBfIyZgrw7nHOOKwd/2s1vWhXfKJ7tQ7IbfCtbGjIWuqWs4PSI8hJetz
	V+WTMib+rYcI2o2PXEnlA2NBrWwZPPcyU9kg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzg1-000000082wA-1xVi;
	Fri, 11 Dec 2026 20:24:42 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:24:41 +0800
Date: Fri, 11 Dec 2026 20:24:41 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Subject: Re: [PATCH] crypto: aspeed - fix debug Kconfig guard in
 aspeed-hace-crypto.c
Message-ID: <axvriaOIG0zhMsew@gondor.apana.org.au>
References: <179635036578.74470.16637355587084242712@163.com>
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
In-Reply-To: <179635036578.74470.16637355587084242712@163.com>

On Fri, Dec 04, 2026 at 10:12:45AM +0800, Pengpeng Hou wrote:
> The Aspeed cipher debug macro tests an option that does not exist. The
> driver-wide CRYPTO_DEV_ASPEED_DEBUG option controls the corresponding
> diagnostics elsewhere in HACE.
> 
> Use that option here too. This changes the diagnostic path, not the
> cipher implementation.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built aspeed-hace-crypto.o on x86-64 with GCC 11.4 and W=1
> (CONFIG_CRYPTO_DEV_ASPEED=m, CONFIG_CRYPTO_DEV_ASPEED_DEBUG=y,
> CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y). No runtime or hardware test was
> performed.
> 
>  drivers/crypto/aspeed/aspeed-hace-crypto.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
