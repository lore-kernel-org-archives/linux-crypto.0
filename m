Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510252;
	b=gSiDj4cyJyCFj9Rj3YVHMvmoESQ5O1swaRZstc9kwIM3AVrv1Zew4hb8kxfH0ZUZ3Z1K
	 aZ9xFn9MUFwNys7Uk9+xHN/HkW9XGp4T1y1av8jalY1WkF5SbTgFMfnsqcomgNhLU1QVZ
	 mFWLTjJ2V2yvnOkrUsSaEpWSmY3SaAcUhr/IQ46zs0Tq2Io53Z8x0uZbme1zCp1/Fqmqh
	 cXXMivi7s1VVqnv+fehF1RKc3/mXjngMJEpN/tT2XLoF5DlQrJ/iyNKH3gKpI23EwH3mI
	 dPYWS6I4V3h9gGnq96lMZN7l44uZtwFa+v9Qmk8Vku3kZMFyVZyKgFjNsPlj1jQb0VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510252;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iFOsGeewI6msdc7tlzbZDPs42TwVoYHX0k+Tr8BOnL0=;
	b=i+uuTyr3TfkIVp55Pw+qS3X2veDCD3GimPIT6YAr6QBEokPCkhenqF4buM+T5brPOKqE
	 R4EnASuPBbNOzucdVTLGlS/UEX96G1v7PytB6xDo8aLWN0t2wMIARvY1VEdPjcH8GIvFy
	 p4sTEF42nuyIfYTd7mPfz8cCerwzKkHe9UmBDXqZRLkVdxKrAEGNXUk990dyVfjYZvWCL
	 xIxXG2bUQ2/dxV5VOkD9xu68XEZ/k4Q5fx7XwTCRXwuclsxLuivKosy8uW/bbOOWGzX5H
	 8zNtohZ0aq892p7/+jFngonSb9MtjSr+uXdgHhrHJSKuEKuCNLi88Jzn80pcGCX9kDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=LZj71I90;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B60606A334;
	Thu, 17 Dec 2026 12:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=LZj71I90
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=iFOsGeewI6msdc7tlzbZDPs42TwVoYHX0k+Tr8BOnL0=; 
	b=LZj71I909kpTyLmZVwslPS6tIfw4msQLI5gSc3orK393NQ/ks6UEIjo/q/8C1EjW3f2jvDB1etR
	1ys996lUzfZcvvG8RD6y2IxYJ3yiNcruY31JHplUvdTDFBxeSiLMZVQWx69JZhR21b+/2hlkkYjee
	RtVnnJUjaCZW5MK5qRG8wFQ+Zkur+mX6lKmINqs60QiF4iYKTm5teVCcVeG48cSyfF7tANxMUVMdO
	XRu+l+2FdBMVen47g8EnCAvgyLvQLOa/BVhaAmHMLXH7xDN6dXuBeHmq7PZnZekkx/awrsP8gugut
	DKho9xw9Gr9cgX7FgoXTxbN5pIiSfPqFipog==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAWg-0000000AKKj-0XcC;
	Thu, 17 Dec 2026 20:24:03 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:24:02 +0800
Date: Thu, 17 Dec 2026 20:24:02 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Dan Carpenter <dan@pereq.eu>
Cc: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	"David S. Miller" <davem@davemloft.net>,
	David Howells <dhowells@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
Subject: Re: [PATCH v2 0/4] crypto: miscellaneous small fixes
Message-ID: <ayPUYovxNUwY72VM@gondor.apana.org.au>
References: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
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
In-Reply-To: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>

On Sat, Dec 12, 2026 at 01:24:00PM +0300, Dan Carpenter wrote:
> These are some small bugs found by an audit at Pereq.  These bugs are
> minor but obviously not intentional and the fixes are easy one liners.
> 
> I have tested these with live reproducers except the patch 3 where
> just I changed "smaller > bigger" to "bigger > smaller" in the
> warning output.
> 
> Changes in v2:
> [PATCH 4/4] crypto: asymmetric_keys - Print the correct offset in a debug message
>   Sashiko pointed out that we were still printing the wrong offset
>   number and the other existing code in the file was too.  Both are
>   fixed now.
> 
> Link to v1:
> https://lore.kernel.org/r/20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu
> 
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
> Dan Carpenter (4):
>       crypto: rsassa-pkcs1 - Fix check for no hash prefix
>       crypto: ccm - Fix off-by-one in set_msg_len()
>       crypto: asymmetric_keys - Fix warning in pefile_strip_sig_wrapper()
>       crypto: asymmetric_keys - Print the correct offsets in PKCS#7 messages
> 
>  crypto/asymmetric_keys/pkcs7_parser.c  | 4 ++--
>  crypto/asymmetric_keys/verify_pefile.c | 2 +-
>  crypto/ccm.c                           | 2 +-
>  crypto/rsassa-pkcs1.c                  | 2 +-
>  4 files changed, 5 insertions(+), 5 deletions(-)
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261212-crypto_trivial_v2-b91eacda5f6e
> 
> Best regards,
> --  
> Dan Carpenter <dan@pereq.eu>

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
