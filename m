Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509240;
	b=csXfvsh/OZa0U9o+pbkV7UviX2InQhKobUelZ/OvLOSlIvWmsBLiMAPQaLp60PUyVlVl
	 N4fDvY8x5YVATwcZykfeHIaPfysbM22O+Fux5RwUHfZ0g6y4vRMeEPgpe7kZFArfHUsAN
	 MLEkGZt+RzahWTCLQpRXCbh40dnoFFpbfFn7fViyblvupzYN7eIRswvTyzViP5cOxxQZm
	 xYLBQrHx/P69WeqgRgxT4D5f5I5txCRZAl0yEp+ysN8GVO4vE6p5m5YqXxAzLFdGQlRFd
	 nxK38OEX4BcypGd2l6r0dE+4xo51lyd5DpPKGdNnHwY9ID27XW7lJe6RVHLM/3rjQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509240;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5+xUdpDb+e3TbJPTfiDB8PhxbsX9XXfskBvXItvPhko=;
	b=vb/+65UqmJRFtFcQzD2XvY4skyILBdyT1xKh3z/9fonC+Z3ScyqNHIBeynbWMIX1UlT8
	 2yDTG2WI8R2DOkNYqqAb/9cAdgQPmia6BqjfkVivLPR7Q0asPiE5qcXe2ovCHkDRRGcWd
	 kfYeSsCHfq0BUsfrVBU61K/DYQXjflnQakOM1WClHAN/lkjf5NuUlBU1pT6DfmOLLbh4X
	 Kk5CXL385YEV6KVj0pIo6Hv/ERu9ZTeLW0hMT4mL3MBv6j9S6Wf90GzK62XYoyegSGLzV
	 6RhL9bg/TwgT+6XEN8Rt3VqxNeOIBUjvJe8f66lk6/Xi6ysFth+tNgyq3xkJSizsaGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=BC62b+dY;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C036606A31D;
	Thu, 17 Dec 2026 12:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C036606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=BC62b+dY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=5+xUdpDb+e3TbJPTfiDB8PhxbsX9XXfskBvXItvPhko=; 
	b=BC62b+dYUTNv95SIMg9idtJe6s1wSFvLFbgR53t4MVJlWsCA1VfkWyDeWh3JB5bxcDLyZ0ywfqQ
	bNThm/uSWnffYyGn9baZ3mWYN2buPwm1z5iWzX7hZvs8X62OYtS6UjzjoARAyG5qV7ZbQp8usIhsr
	JuTAKujGlKroQGcH5jVQqFHWDczwpZcBanR7KCNOUBGIKSYLFWzc0DTpy5oSPBdZ+WGXzeCDBCA/d
	LwPEWMVJn75nTIPCuXmm3TP/pF+mYhgjMNFwxHiJA06cRaRVoXXpgFAH2t7a+eJMPMwyKOc2HzVxz
	VnDn3jYr5qfjnlVXZy6NdA2TpKSkzIbH77SA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAGL-0000000AJsp-0Uri;
	Thu, 17 Dec 2026 20:07:10 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:07:09 +0800
Date: Thu, 17 Dec 2026 20:07:09 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Vladislav Dronov <vdronov@redhat.com>
Cc: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	=?iso-8859-1?B?Suly6W15?= Jean <Jeremy.Jean@oss.cyber.gouv.fr>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: rsa-pkcs1pad.c - reject undersized keys when
 encrypting and decrypting
Message-ID: <ayPQbdeAfGXH0AuS@gondor.apana.org.au>
References: <20261207203016.49801-1-vdronov@redhat.com>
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
In-Reply-To: <20261207203016.49801-1-vdronov@redhat.com>

On Mon, Dec 07, 2026 at 09:30:16PM +0100, Vladislav Dronov wrote:
> PKCS#1 v1.5 requires an encoded message of at least 11 bytes. The encrypting
> and decrypting functions do not reject smaller RSA modulus sizes. Implement
> the same fix as in 364e520095b2 ("crypto: rsassa-pkcs1 - reject undersized
> keys when verifying") and 4cf50332b538 ("crypto: rsassa-pkcs1 - reject
> undersized keys when signing") for pkcs1pad_encrypt() and pkcs1pad_decrypt()
> functions in crypto/rsa-pkcs1pad.c.
> 
> Given the code in these functions is same or very similar to one in
> rsassa_pkcs1_sign() and rsassa_pkcs1_verify(), an integer underflows can lead
> to write OOB or 1 byte OOB read.
> 
> While used less frequently, the pkcs1pad_encrypt() and pkcs1pad_decrypt()
> functions still can be called by the asymmetric keys subsystem ("keyctl
> pkey_encrypt / pkey_decrypt" with "enc=pkcs1").
> 
> Fixes: 3d5b1ecdea6f ("crypto: rsa - RSA padding algorithm")
> Signed-off-by: Vladislav Dronov <vdronov@redhat.com>
> ---
>  crypto/rsa-pkcs1pad.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
