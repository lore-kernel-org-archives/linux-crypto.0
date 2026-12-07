Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621429;
	b=K5dyRwnogSko54MEqHRTg5EmaWxyzJYzBv90uAqSNdXjQDblQYI47H6me1vq4zZFvlnC
	 szSjajyjh5NO8K1qqZvgJr+d6WbjtzV9uf9m7lML767rocvWlIyCnoRbu17qyRO1Imisb
	 Nvn0MCRebgCnl8qqws912md8wnPQC7v7yBb9Y2K05yVR5BNHhRrk6hjgcBJKndDWcOM44
	 lyWP/Vo23cmzPENBTHniggkEiVQ9Cyv0NcUX4MD/3neCIqN9X+alWn8fSvFFpr09nk0Al
	 paeBJO2NuWA9humJtvK9W0kcheRNcZpD1UENCFU2xYCALFzdSwo8Ht542Iok7TzK2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621429;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=P4vrOKdcX6pRE1IhOMqaql1bQ1nZLDBRu5FtsBBemRo=;
	b=CafMaO3rjJtHHLUn7FlL1+ovKIVNRVkTit6B44cEZRMuH/+Kh08c0uXIF7URvN43xs9a
	 GkX+Kjb0mTzSGvngJ64ZaiVfuySRX8uBhxYTQWofF69aNJWux9a+mkf0JxgtDMhpCGSvd
	 tmSuyxmZPteNGozUXH/jVdZIkvj4UBt8YOaJC/5gTYZzUupc98oHjXq83CFYDQMRoi19y
	 jBsM1NtW8L/AwVp1cx7eEC0t9b5e08ZIE3PDRqAfn2/qNB6FRxu5wVcF9OgQX6ARTtlo0
	 OU74sF/F4wi5QUleCBYiK7klLP402hTJRb1AWJEuzgHhlFLE0PZ9OZTLa2i3jttl1Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mzIu23Vq;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15935606A681;
	Mon,  7 Dec 2026 05:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15935606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mzIu23Vq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=P4vrOKdcX6pRE1IhOMqaql1bQ1nZLDBRu5FtsBBemRo=; 
	b=mzIu23VqUz59SOqPDVA6MYHR6KFSmaskAX+mEHHlctNMxMif+b4PLczzolBEOvfEpBtktLJxlmU
	Xlkb6wWBzL0zn20aqHaJIBSFf2FuTyQAVHdv7qvpNIEdHuzOmEI1D2W65ihqSQfo0zguSD6cMV8Tl
	CGfpDLD1fDvuwGWO1kDHBhOX62xc+qpjzdK3FvVYGu9smWoo1qU6JVZ6cFHxEtMdL6FMw3Lwokzah
	1YF9RZGCS8MP+GSNz9JRXnYdWLEhRRb0QSSevzt3pvowtbRKlyuWtSpdxiMJUESWd3uJwxEnpfTwr
	MZs+74/C9FZC7U6+Vav+OluyhjMa0As+FZyQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaRIs-00000006Ahr-3LG6;
	Mon, 07 Dec 2026 13:30:23 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 13:30:22 +0800
Date: Mon, 7 Dec 2026 13:30:22 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: davem@davemloft.net, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] crypto: scomp - Bound the single-page source scratch
 buffer
Message-ID: <axZEbgwaLbVkP_bQ@gondor.apana.org.au>
References: <20261204081833.32720-1-fangxy@xiaopeng.com>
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
In-Reply-To: <20261204081833.32720-1-fangxy@xiaopeng.com>

On Fri, Dec 04, 2026 at 04:18:33PM +0800, Fang Xieyan wrote:
>
> diff --git a/crypto/scompress.c b/crypto/scompress.c
> index de54227203ce..1c36141fcd40 100644
> --- a/crypto/scompress.c
> +++ b/crypto/scompress.c
> @@ -186,6 +186,9 @@ static int scomp_acomp_comp_decomp(struct acomp_req *req, int dir)
>  	if (!req->dst || !dlen)
>  		return -EINVAL;
>  
> +	if (!src_isvirt && slen > PAGE_SIZE)
> +		return -ENOSYS;

There is no need to allow slen > PAGE_SIZE for svirt, unless you've
identified any existing kernel users?

So this should read:

	if (slen > PAGE_SIZE)
		return -ENOSYS;

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
