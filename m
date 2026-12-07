Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611588;
	b=33f3KMCDA2kwODU0MnZil50O6OAYrrtfpRn9ledEprFzAub6QcuOVhW6If9nys32hpK5
	 nfvWRWdHvTwH6cdLbUF/xkXwELthDGaVhbMNrj/xx0mjjOICTwSfc8R+53abBomQ3JMpH
	 HK9cqUsItzaW9EdbdJqv5Kck1gbZY4tWrEXgXKJiQs5WF+5OEvFMGF93KtZn04L9NYCJp
	 zWQ2KFD3IjpxSe7q2DcWUmwxCY6eEDWCVP8Kd0f3KH9QSJMoTvNK4AveQ3BLQvTIwt/br
	 RzJxl+Cm0iqhKp+IJUZQwJ5iW1G1WNz9JhpOtdadW8Wn+HMJC0+0bgvx/0lJ2gFsioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611588;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Z+Jq3+Xms++zmWJqaU6q7cJ4najpAf+d6PzvQq12CNU=;
	b=Mpb2fi5EFA3Dw53adJgULHgchIjJJCxh6HbFB/AdUTfnzlNtbVwUSWlhmMtc2h+QioxI
	 sdJ26yWS+khUK2//JQ780h6PGEklas1i90c/Wjl0gNowJW/Xmtv5b9Nq5DfXhMQh/TAR4
	 wbumQiIhq+rRfTlPLq20YlrxSsK5meByWgwVhe9oY9iq4WTDO1nr0fAIO3wPm6rj430s2
	 ZldZvKVS2EIBunMU8kPdQFCQhVdBUEwZhJjgs6TQ/BUKwvA5l4iqlCPJbVfq97wkPXwFV
	 Vad1SXyu44Tjz1gfKwbRsDiT6hQAPhnSUJNgOMjYoFFTbQTEUM2g+tq9mVg8aaHRfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=ZZ2+c1Wj;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4D0606A31F
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 02:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=ZZ2+c1Wj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Z+Jq3+Xms++zmWJqaU6q7cJ4najpAf+d6PzvQq12CNU=; 
	b=ZZ2+c1Wj+JM4DaFqeWdnqjn/FgwMR2bfRjhZSIwVr7+6CIlsveKiYqInYV9ClEIHk9nsg59UBFO
	eF5pPo0gWw/LRUluR0epiPA8FgL4o9R3RUMHv0Tf8FNG8RX2Xq4tEUcKNsTxN/KsLRGS5CitkFUfG
	95Fa5cIQNvzKrBJRlnsx98b4RKPr0VPs+i2n363TGPP+vgSBxzKlm3oTyaOD1FB1CEVPN4WHNBuFN
	jnB8ZcQVHsKPfOKslAZ0uQM7k85K41/xvG80diO7vb5v961Q8X1ZPUECKLGU3uKzT4Se+NhvPLskv
	q7GXoSSFo9rh4funuXQ/N3QwhF3SmoaOt3AA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOkC-0000000686M-1BT4;
	Mon, 07 Dec 2026 10:46:25 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:46:24 +0800
Date: Mon, 7 Dec 2026 10:46:24 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: horia.geanta@nxp.com, pankaj.gupta@nxp.com, sahil.malhotra@nxp.com,
	davem@davemloft.net, kuba@kernel.org, leitao@debian.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: caam: Fix double free in caam_qi_init()
Message-ID: <axYeAJ32sQT233ze@gondor.apana.org.au>
References: <20261129073903.1614904-1-haoxiang_li2024@163.com>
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
In-Reply-To: <20261129073903.1614904-1-haoxiang_li2024@163.com>

On Sun, Nov 29, 2026 at 03:39:03PM +0800, Haoxiang Li wrote:
> If devm_add_action_or_reset() fails, the error handling
> function caam_qi_shutdown() would be called to release
> the resources. Jump directly to the temporary cpumask
> cleanup instead of releasing these resources a second time.
> 
> Fixes: 82c81e740def ("crypto: caam: Unembed net_dev structure from qi")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
>  drivers/crypto/caam/qi.c | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
