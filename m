Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505486;
	b=EHZ3lrGAnSa1RpUpl4NDcn0FgMiJyKINgRofUz05q7O60TxZFIAGRNema8V4AWmApzl0
	 TPus4PjixP/NTBMZuJMs9GNvrO/jTeDeYoW0r2NPyE+tDxOp4czIGWYDYvDUF5+bA6Ey6
	 mtm4ahoQgBcSVZJbWVObBzQ0cp0PZBeAvrswVshCMH+l73APJZNuohkSQrm9dv42cVsEI
	 tSHnOV2oWxFdkmtakTyi+r26o2vFOOrczBTtX6lFSKHCDpsGUeHffnb+LDbGL6daAjaU3
	 0G+j3kuTQGVRlFmCk2Lu+TSk7alE4sPuO1r0WwW3B8k2r/nNj5J0KV15c5DJhs+qefQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505486;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pgtRcFu63kIfBO0D1AeDurFJo5LrZokl3wPdX79NnOI=;
	b=y5Z32j3f2iH++bdBEhfcj2fNRU7yHnZ3Jd74lFt/0OsE/AAFCozrxoTGbBEIqnUmAyaN
	 MYVWF9WS3/TPaTULLjChb6YaCUiNcNBjZj1H70iv3DFs6BF+YdqCD1CFv3y8659wEZMXH
	 zWQiJg9eL9uMvlgofCw17eU59hJ7Fagqt8B46LnBujcF0qELokS95UeCASD9nmfzLQcsV
	 g7+Ir2YXTs8xafQ3AtLtNxFIh2B0nwu1qZvMFeLE4AHGZXBmp58/biNWfJM+7Y+Wh+I6b
	 n50s2YztQybXImKjLxITHARuIlNAwzrx/gqAMmrRqJHO9FmCuNp44XFiu6zP5lfWRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=bSMLIJUQ;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4846E606A329;
	Thu, 17 Dec 2026 11:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4846E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=bSMLIJUQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=pgtRcFu63kIfBO0D1AeDurFJo5LrZokl3wPdX79NnOI=; 
	b=bSMLIJUQwOeAXtXoWf8NCJjApduA+9fAI+shtFmQpxiPitJ4ib6Az5DZDXkYWQxYn4OeKqUzhkq
	VKsEbwKv+JKeU3mUFrB95geMTk64Mexiwo7f4Z9tPPOb70Y5feEqW7b4LahcUt6NM29kQ3i8sgRfb
	/p7D95qdf02okCVeuVnTcV1I9P9Z/1hT/JSmSVvrC1BjbBQguZdrN5b5QgLT/4WTnfnE9ko3aGSQO
	YtLxeBpsJBL1/WTgyKEQIhK7rULitMN+nbMl0I6Posddd3MgCGFEpBtLfHVvrNQkNkNAPajHd4fCb
	Qn70y7KQaV7y+jxy/LG1mX8Ii5tC2y8iBksg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe9Hq-0000000AITL-35BM;
	Thu, 17 Dec 2026 19:04:39 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 19:04:38 +0800
Date: Thu, 17 Dec 2026 19:04:38 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Olivia Mackall <olivia@selenic.com>,
	Laurent Vivier <lvivier@redhat.com>, virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH] hwrng: virtio - use the virtqueue passed to
 random_recv_done()
Message-ID: <ayPBxr2b7C0olw8S@gondor.apana.org.au>
References: <20261213063400.1522688-2-oss.patchbox@gmail.com>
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
In-Reply-To: <20261213063400.1522688-2-oss.patchbox@gmail.com>

On Sun, Dec 13, 2026 at 06:33:56AM +0000, Yuho Choi wrote:
>
> diff --git a/drivers/char/hw_random/virtio-rng.c b/drivers/char/hw_random/virtio-rng.c
> index 45d87c0614a5..24b661fcb088 100644
> --- a/drivers/char/hw_random/virtio-rng.c
> +++ b/drivers/char/hw_random/virtio-rng.c
> @@ -45,7 +45,7 @@ static void random_recv_done(struct virtqueue *vq)
>  	unsigned int len;
>  
>  	/* We can get spurious callbacks, e.g. shared IRQs + virtio_pci. */
> -	if (!virtqueue_get_buf(vi->vq, &len))
> +	if (!virtqueue_get_buf(vq, &len))

How about adding a NULL check on vi->vq and treating this as a
spurious callback?

	if (!vi->vq)
		return;

Who knows the host may be trying something funny on us.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
