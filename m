Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510312;
	b=gb1g5CqHyWzdOZ4nmjJdPgoNnoVqnizyrdY2O3jFgX59VKOiw99HKyPp9xXYhjuzH7Gb
	 eOXxszm7TS6iqz8kd1lHcTADgCn9VlelFIADlzOOM2S9tEQL6VPO4bmxIftS1K7HK//j/
	 6wvRZ+F9qGKICH5dzeWRs9Lx+j3Nhz5M+5EaCznldtH5Cr+PWjE6MiKtyR9MArak568Og
	 eLqaHYLK5mM+qD/dkZ0bA+ktIkSdfnvjom2fULSbHaDO5u4/FVejnSFNaMI+19i3SDXFz
	 UmUPISx+1F2vUaprIKcHtp/wtWwA29X3AuVlIBKKgZcx7cpXJschUTuFabeQJ3kfaZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510312;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QWGX0hzbrwuPSMm3qPePnuC2cFe+s26+gGsJfDevVfQ=;
	b=oNQS+u+YxPl4pYqTHllYUdRVKAQSfTDK+fmadgoRmYqBOqBdDkQKKjrdrpmcUV6j4ACr
	 8ijblFt7AuyBiqHHdk9pxXn1hrMVH9SbiRhwQc9KPA7DAtWFbmXJLISO2sGdLY9iI3uvD
	 ixuAvbDZPTg9+yKbVt8okvt3pFHuMInwvUwqPzykJY9ZM93X1Gt4H2gzbQYkaC3ozTp8a
	 wG6Pn5TjMwNbnrMwDcvf4nU1epnzQlYL/vhyRxT/e4hq6RHpe1oscDXNH18XmTIa9JbzE
	 snimDOlnoyTzR1LaPjUS2DaMvz/M34jvQ0nqjIcBjE4q95dML++mxozqkGDBo8TCqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=S1dyBlTu;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC050606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 12:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC050606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=S1dyBlTu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=QWGX0hzbrwuPSMm3qPePnuC2cFe+s26+gGsJfDevVfQ=; 
	b=S1dyBlTuz2gsGThqypxN0t26urB17u1P7N5/OLwSbGA4R7s1jx3qKQhF9qNt/SY9DU58LrjMEjG
	bL462f081yaBXv2r7pU9CWYthC/Pz6vIimcrAuysjgIm3tBQmZU9ssD+6TtjdsEtIbspPRkEbpm3V
	OBE94tA/DWjdYiRgKNO5Y7mVefEMqVb9tDtwjIUOX1E1LPQMMfyDHHYYQshIi3AQ3bqAsImcWpxiS
	sfGtMSjGcQqJqaG1RA8RRMzEjG9QruILFnRhFMzeqPcrP6/EgY6Zw3O9PnHitEhX5k/jHj71QXFrj
	nwctnp99nA1naTjXUhSZKi4Hni/a3QOaU6DQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAXk-0000000AKM5-1WuT;
	Thu, 17 Dec 2026 20:25:09 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:25:08 +0800
Date: Thu, 17 Dec 2026 20:25:08 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Wanhui Fu <fuwh1120@163.com>
Cc: davem@davemloft.net, blum@kernel.org, kees+treewide@kernel.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: bcm - Drop the session count on AEAD init failure
Message-ID: <ayPUpAvL6bwekZdc@gondor.apana.org.au>
References: <20261213084807.1056927-1-fuwh1120@163.com>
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
In-Reply-To: <20261213084807.1056927-1-fuwh1120@163.com>

On Sun, Dec 13, 2026 at 04:48:07PM +0800, Wanhui Fu wrote:
> In aead_cra_init(), generic_cra_init() increments the active
> session count. If crypto_alloc_aead() fails, the session count
> should be decremented.
> 
> Move generic_cra_exit() next to generic_cra_init() and call it on
> the allocation error path to balance the count.
> 
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/crypto/bcm/cipher.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
