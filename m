Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510295;
	b=ylsBfF1wGx9s0koEiqoD7A/P7OhvY/LvRfQyQxh7DQvvkB/Vgp3/xdZ/2dPRMjPmyzt9
	 Ej2uWmAxJVjxDrULirDo8G+gRj/3LnRbFRmI40B6anUayfC1/ePQRF2Qequ4DE4U+FsPb
	 3TcEYlGJ3u2Qu3KW/2xTWxebfyIwFg52ZlOAzp9Cmi7qu3vb3igdffP4QCD9eddTflTr1
	 b0KsJeEiLE8iN1f0HO//3YaytyRDyoMchrt0itYvq4xz1RfkigkHfqAxb2IFQeP0swfFa
	 4svjZvrJwIC+BM6fBEQKKsxo9tPdrkyC4eMOAUpDFQySxoXY4NzO6Ts4faUHXrWLldA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510295;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=93fxlUNXekIojrO3Q+lq0zgfrR0/7K7C7WNwDrwsbOo=;
	b=ToLcewG3beaNfgpku4mj79luxFa0ObUf62shm01PR7MRiHrOlxLA+yFkB25qRMEbKnXM
	 Jqt+VH/gkxa7c8kzEcCkCd+WEtUdkCnMBR7LBStdvy+sbCj/jbmvp8CQwllcJfNZv0goc
	 I+TBEoRiANVBi+fku0mFH1tBgQysJxYjlsWWKt0ceG9r+rsRvt5HIrB1S7wAiUIqJIQYE
	 4x/gSJoSct7djlEsflX0/AXL73Xn/9fUvcbAjl/99dGwm5Tur6nKNQXipwz8txA5bNYY6
	 OGxLKga6as9PQxc+qaEgQMjjaq9lawckhQ0XSVOlLCs35NFcXDTZqtWivpFkfLQ12bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=anykGZXb;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A60F606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 12:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A60F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=anykGZXb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=93fxlUNXekIojrO3Q+lq0zgfrR0/7K7C7WNwDrwsbOo=; 
	b=anykGZXb4OJsCHRrjwjScbmEVglOZebyiQPH8RJwxriJ9MUCiorP3LqzBZHnRQx5bEg6m8fROu6
	jZ6d5QDkX5T6Z2LcpgX0ihIVxIgaGEHzSR7Wmkv0AUWgHgIfmnNlSVQv2f+4T2LfG9D3NDt9PLITz
	mX2qPnb7n3Urcoga00e0cQjh55j/jFR3CnK2qxNjvrcnFzwdLBI3ESvTwrYTvdo/8AdFRqaZ01cJQ
	o+mjgjVP837r/mfFOfpoUZw1ObrL4+0kJXx0AzsdTPbQhAj3tRspCZ02LvTOChXZiGnfA0YKjTZVB
	H7XZDxBCsj6ZgcaKpmuUbjS08EvHVGWeWDwA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAXT-0000000AKLS-0eST;
	Thu, 17 Dec 2026 20:24:52 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:24:51 +0800
Date: Thu, 17 Dec 2026 20:24:51 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Wanhui Fu <fuwh1120@163.com>
Cc: horia.geanta@nxp.com, pankaj.gupta@nxp.com, sahil.malhotra@nxp.com,
	davem@davemloft.net, vakul.garg@nxp.com, alexandru.porosanu@nxp.com,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: caam/qi - Destroy the response FQ if
 qman_init_fq() fails
Message-ID: <ayPUk1Ejfe9W6rgW@gondor.apana.org.au>
References: <20261213060533.950002-1-fuwh1120@163.com>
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
In-Reply-To: <20261213060533.950002-1-fuwh1120@163.com>

On Sun, Dec 13, 2026 at 02:05:33PM +0800, Wanhui Fu wrote:
> If qman_init_fq() fails, alloc_rsp_fq_cpu() frees the response FQ
> without calling qman_destroy_fq(). This leaks the FQID and leaves a
> pointer to the freed FQ in the QMan FQ table.
> 
> Call qman_destroy_fq() before kfree() as done in create_caam_req_fq().
> 
> Found it by a self-developed static analysis tool and compile-test passed.
> 
> Fixes: 67c2315def06 ("crypto: caam - add Queue Interface (QI) backend support")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/crypto/caam/qi.c | 1 +
>  1 file changed, 1 insertion(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
