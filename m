Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364269;
	b=ihyTpsrJmGWPnjwpKS9NtlfXdoiHgcXRPMiSd1eJxICMTgpSUFukXmHObF5Y1+1IbHZz
	 L4eYwYnz72fHQE6V4Hjm3wsO3F/jLleUIJ2Mvzo1uSPIcnqM0L2SUZgePH3XgXVJSat4q
	 IWAp8U4LhncIfzDDySQhDDfRdQ2KZ6XdbKv5Xi4JdYMqmqQhKhqjABCtdB6XY5lzZCZjH
	 93M5hK0ZFjRfUEqFcQ9DkopPZ++yNVnGYZjlDMxsiZC6GVqJtTHUbbhi02P6X/v+beO26
	 JJAJ7Eemr1/cGuCKNJg8Rms47n7OL1nFT7jDi0zRpX9Yp4NKkG7wvu/TIFk8f+v3o0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364269;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Jgpcx+m449gTeeyPmf32XIhkG1mxLR2Pcuqt5b1Yil4=;
	b=bVbIW79kzdhdHnpAt83QDfMK/MZUDRFORpoQPvI27bwL8rVVZ6IV7I5Fl2reYXxkyt7Z
	 Ty1wsXeEEJJN0d/dHUzCJkKJEdA1R466YOQnk2C6tcA5iDXVB3+j9C8seylbNnfdT+bUV
	 kdui2Isiw51aD1Nkdi+CyCqAI52iu6Gt5o0GMPxUga6SWTYbspbZXxUUFhOD/xwPbNgXX
	 NmLYEL3iH+x8/DLCsiDNUc4hlTvQ9YYnd7a7cNB70SFYyAUQHe2rCQDWvdTUeEH1ObnRC
	 rjiUihl92PlZ1nsFkeHWwIJ82zxT+X6sDqZLnp4quKrPW37WFrBGYCE23mY7cBsXKjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=sdh0dyAm;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6677F606A322;
	Fri,  4 Dec 2026 06:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6677F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=sdh0dyAm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Jgpcx+m449gTeeyPmf32XIhkG1mxLR2Pcuqt5b1Yil4=; 
	b=sdh0dyAm3o8ZW5/QWnTK/8ls0V5Fn00b3HK57h5rKzv0Ns0HCMyS1QOOENWyYtCROEnh6guwvu1
	nmLHTotfKOqY3YFbJG2eSFBxWxKEUtLxiojuWKN0YNFX4h6EBfRMloawyRx5XKw7j//HY8NIOLN07
	KH+Z0/LRibdnAH0aSWy8+achCEKHa34XUVavmNSVjmX+c/yd02P7vKENbTHKQdvYOqlaF0nfpOugJ
	0c7St3tQWDsU/KePdhqqaPa+48STZeODaGblrMIZkWj1v82LytkpaZoKTggNgVoeMJEi7s6b7Q7Vq
	SFTD/3e7x7lu1g8zd7CoERfNypWAsY2xcR8A==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZMPB-00000005F9Q-1Qny;
	Fri, 04 Dec 2026 14:04:26 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 14:04:25 +0800
Date: Fri, 4 Dec 2026 14:04:25 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Cc: davem@davemloft.net, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: xcbc - use init_tfm & exit_tfm instead of
 cra_int & cra_exit
Message-ID: <axJX6XN8o4cbNGUT@gondor.apana.org.au>
References: <20261123104030.5378-1-raizudeen.kerneldev@gmail.com>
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
In-Reply-To: <20261123104030.5378-1-raizudeen.kerneldev@gmail.com>

On Mon, Nov 23, 2026 at 04:10:30PM +0530, Mohamad Raizudeen wrote:
> The cra_init and cra_exit fields of struct crypto_alg are deprecated.
> Switch to the shash-speicific init_tfm & exit_tfm callbacks, which take
> a struct crypto_shash directly.
> 
> This also removes (void *) cast of tfm->__crt_alg and the manual
> crypto_instance_ctx() conversion and drops a stray semicolon after
> xcbc_init_tfm().
> 
> No functional change.
> 
> Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
> ---
>  crypto/xcbc.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
