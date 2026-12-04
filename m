Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363023;
	b=SLIzCQfUoyOdaUAyO9rWuDs/8Qqzb9AfBhWDXnFBYIJK7y3djKKh7UUIX7+6vxERQFpr
	 0gTykLCsUa36Qk4nDacE6iPOphSvI42WObxXTMqjWPDvColu92KmLtucPDrHZCdgzjNPh
	 YusAHsiihrJsuYkKqLefJ3NPWdivmMK9ByeC8iq4VglRt81i6iBRklejE2TrZvxaKcO0q
	 y50CzFSLh1Orx3udDrE2M/t3FY8hOYAqgZXHYyE2/dVfxMHa3tM35BQJDRBjipLtcxEbz
	 SRhl6nEI8rP6/AGIHXdTsV41nYnz+QCzc9auIAaiy/DqzMJ+niUJYo5yRwjwlDiwArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363023;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Newsgroups;
	bh=Isg2VKWDbJbc8B08RGHujTXKhqFDOJcuvVdt9mVz2OI=;
	b=Xd19rxp1wEQiQSboYiD0uOao1hhDFL26GMPvQ4SaVrK4iosY7faIxf5t9hX7cwTo/La3
	 D1YrphcTuGIt0jd+ruuZjfOwcRVO7EtLYjzBM7VZrZaFd/7iSEEMZUHRTBrnCzOYdNX+p
	 BzKfnkPAdMswOUDnwqv35kKFaWoKNTMY2gZTeuRSnxL7lWpldMvEwtox2PYVmj2/ibW+e
	 Yf2+xL1ZLpSaLQ5H5CoTIo6b74c9DvpApNuMc909f2dXX/W1+SROveD8mF6tbCEleaoav
	 ocGNxfcHCWFnWFvMi2U3C9Pv1LpQiLNJqvqtkdbuyNIZSFA4aH8p2l5aATcz3FYu1yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=UJur25Bq;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AD6606A330;
	Fri,  4 Dec 2026 05:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AD6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=UJur25Bq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=Isg2VKWDbJbc8B08RGHujTXKhqFDOJcuvVdt9mVz2OI=; b=UJur25Bq2AxSOH1ssU4UZqZzkq
	F7EOp4Hp87aCDewUfEh2rTXU3HqnaF3xrMtVNY+uq4AmGLlxpQDD3RCJ+EiEYyMIqEjuMANfmiWOE
	sGG3bV5H76qmMAHxVtl6tdRmqA9N7lAXxC7aRFnmPazrPxe1HMaIqvX0N4zS0rqy9loGQ2tI9d8Ed
	QBl+dMmF15f4u04/iafy3qWVSNWCpwbMcWYrZoXTZAIBltxUlc69QefOF0jMBIUeSBuTAMQXrHPgR
	DbpzsSWMkgWDG8D5ULkLAOWU7xbKm43tUEdFGqDAttvo/qX0pDV+0xQusSqZlCOk3iwIdY00LVjvF
	17h+1HWA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZM53-00000005Eke-34kF;
	Fri, 04 Dec 2026 13:43:38 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 13:43:37 +0800
Date: Fri, 4 Dec 2026 13:43:37 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: davem@davemloft.net, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: scomp - Bound the single-page source scratch
 buffer
Message-ID: <axJTCfxGcivTc4m2@gondor.apana.org.au>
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
In-Reply-To: <20261128145056.78807-1-fangxy@xiaopeng.com>
X-Newsgroups: apana.lists.os.linux.cryptoapi,apana.lists.os.linux.kernel

Fang Xieyan <fangxy@xiaopeng.com> wrote:
>
> diff --git a/crypto/scompress.c b/crypto/scompress.c
> index de54227203ce..02438d8f1751 100644
> --- a/crypto/scompress.c
> +++ b/crypto/scompress.c
> @@ -232,8 +232,16 @@ static int scomp_acomp_comp_decomp(struct acomp_req *req, int dir)
>        struct crypto_acomp_stream *stream = crypto_acomp_lock_stream_bh(&crypto_scomp_alg(scomp)->streams);
> 
>        if (!src_isvirt && !src) {
> -               struct scomp_scratch *scratch = scomp_lock_scratch();
> -               const u8 *src = scratch->src;
> +               struct scomp_scratch *scratch;
> +               const u8 *src;
> +
> +               if (slen > PAGE_SIZE) {
> +                       ret = -EINVAL;
> +                       goto out;
> +               }
> +
> +               scratch = scomp_lock_scratch();
> +               src = scratch->src;
> 
>                memcpy_from_sglist(scratch->src, req->src, 0, slen);

Good catch!

But the contract is that all callers should have slen <= PAGE_SIZE.

So please express that at the top of the function:

	if (!req->src || !slen)
		return -EINVAL;

	if (slen > PAGE_SIZE)
		return -ENOSYS;

BTW, did you identify any callers with either virt or SG sources
greater than PAGE_SIZE when performing decompression?

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
