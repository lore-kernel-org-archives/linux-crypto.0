Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611412;
	b=RPgjRGEH9kZ4dzotbZtKNyfKL3V47kueoFO55/ueF3cGg7ROMjmuSkYszVN1Ojp+giow
	 wNwyNYIViy69FgJHMV6HDxG5Q5HB1gzywbeK3WviJBLJ55m7wTMO+qEZnhLdcdas7uAfU
	 CmRgBmpH155630hqSmCov0KG5+9W1NvfaF8IfgA5ILk2PesNR5gL+IsXWj9xhRqxynR1/
	 Extsc3njOl95Lm+dWhdZ46N+hDoklhZoUaMGUmtYr27QSTVAO4Iqn8YU/866bBvG0yO3U
	 FFXTIL9mmObXOLZChNJiD1Tw7bqBRiXRs6wSAtpD5ps+2KSV5ndxygsW7D2Ym+rBxcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611412;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OL9Vsz4VYNiXR+UwGY6b/FmCpwmNQYep8Oo5+XoTkSE=;
	b=yV8y7wumLWoVcGb3f/jDHuW9Xw6a1cbwAHfeoE5fA8lYDK/TCCNdJXoyxQPT+QqwZxlP
	 P5oetJK9h1pxPGDv4n1GoQn6HIxUED+QXsHo+gMxLJijohJ5Gf7prmsH+KRIpF8Ts7wsJ
	 yudT4YWmS5o5TMZ7vcxXbgj29YUSmc7sLcGZNc8YUoqcAyto4BirJ2mUlo5gS1pUn4YX7
	 KgUoYAtBDb2DyiXn/m1yre5kbSw+34dca4fJXmUbcLreNuNaF3jaIU7GX7+Xb3rfY4t6q
	 n/wMBSFRtbTLGF+0jw+Mp7GTfHjY5PhhJSiB64JduiJxyRTJyeLC1GiyO+gDgxddCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b="DUVG/UK8";
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C70606A31F;
	Mon,  7 Dec 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DUVG/UK8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=OL9Vsz4VYNiXR+UwGY6b/FmCpwmNQYep8Oo5+XoTkSE=; 
	b=DUVG/UK8OOTFKEB+NaYaTC9Zsm7Lqj4uv8fNkuzMck3CXzCrMuqC+ShGYYly0a5+dGrU+I5Hmjh
	0IjLixFJJo6CKzXTeYNSJwftG3xeaUjqheV1uhwn/9rNiCXRCehwwpUise8sIs5eFeC6ZNhthgDSX
	tf9Bjg6rtbA9FK3eT+KzEVFwcPbW4BCfnibEASCV3+EDsJRM3sBDcP7liWxwkrmi8rU25ntT6r1PY
	kEReOdx6gtxT3afwZnu/Ip1x/JxCKexG8qTgq4eRZ41KDQ1vtq+fyDqdXL5if8SUBs5gHrOrW5IgL
	1XuzU3q0zz81i3mXSUlkPHYJcYuqx02B/Pgg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOhK-0000000682A-4Am5;
	Mon, 07 Dec 2026 10:43:28 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:43:26 +0800
Date: Mon, 7 Dec 2026 10:43:26 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Guicai Ma <maguicai@kylinos.cn>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: af_alg - wake up waiters on zero-length final
 message
Message-ID: <axYdTsA0-7JWRYPg@gondor.apana.org.au>
References: <20261120083244.1156396-1-maguicai@kylinos.cn>
 <20261127071211.2778867-1-maguicai@kylinos.cn>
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
In-Reply-To: <20261127071211.2778867-1-maguicai@kylinos.cn>

On Fri, Nov 27, 2026 at 02:12:11AM -0500, Guicai Ma wrote:
> af_alg_data_wakeup() checks !ctx->used before waking readers, which
> does not match the condition af_alg_wait_for_data() waits on:
> 
> 	ctx->init && (!ctx->more || (min && ctx->used >= min))
> 
> When a zero-length final sendmsg() (without MSG_MORE) sets ctx->init
> and clears ctx->more while ctx->used remains 0, af_alg_data_wakeup()
> skips the wakeup and leaves the reader sleeping forever.
> 
> Move the condition into a shared af_alg_data_ready() helper, pass min
> through af_alg_sendmsg() to af_alg_data_wakeup(), and use the helper on
> both the waiting and waking sides.
> 
> Fixes: 2d97591ef43d ("crypto: af_alg - consolidation of duplicate code")
> Cc: stable@vger.kernel.org
> Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
> Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
> ---
> v2:
> - Move the wait condition into af_alg_data_ready() and use it on both
>   sides, as suggested by Herbert.
> 
> Tested with two-threaded AF_ALG tests on gcm(aes) and ecb(aes)
> (zero-length final sendmsg, MSG_MORE sub-block and multi-chunk sends).
> 
>  crypto/af_alg.c         | 13 +++++++------
>  crypto/algif_aead.c     |  4 ++--
>  crypto/algif_skcipher.c |  5 +++--
>  include/crypto/if_alg.h | 15 ++++++++++++++-
>  4 files changed, 26 insertions(+), 11 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
