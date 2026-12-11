Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991496;
	b=lVYQJ1RR7KEEAZPinE5WV+bsAe+/7BYtTDmUT0Yy+cHxZPboPYSF1MQuRLJpLZ1WCgSE
	 Tbntd35hBaucNT2gOzQh2EJKFabieRuuJqcQwoCOv8pdp3nSjsGxdn395Jt2lFTizDzuW
	 XGvsNA1WPYicAVZgmVG+h7hEWtMQs3tSRZbvCxxp57j73liSxbd2aKBQhQxWXfxO/UEhq
	 YfEcZX8SwhZAhJzM5qX7LJ2K/1zJ6wLGga+Uu2KYe7s4Ubi3WnggDi6ofN8F851g+Zhkk
	 zgcATnsSSu5KkaqucKpvu+y0gKjXrLqQjF8nygEHyT2aa9fOfZgPsKY2YFfh0hyHELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991496;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=75mNpEzMrWYD/o6J2EyPetKVyPUa8oDa1mNDjbkvs84=;
	b=p5X+SC/K0EYGFKcsb4WhJPxFeKJ1ZfsyVM84PJmNrWnSM1dg4Kpkf1vl1cn/U4a39HpY
	 fy+NI2gwDlq1qVZPkAIZKy8e87d2COguDlXtaycFKmAB0XEHWv0dodDML6hKmzzabSqVC
	 pBYXExmZq/DZ80osoyOOoxlJbkwYeYlsyNOb82rcBFHK2jDmB1o0k1ZmEqklVJlL9PV3+
	 M+eFqbakMS1xqjOP4z15Bc5i13CCJkTvzx8aJPtDOEzvyUu4ka55LOjLqD+wGPByEFPSn
	 RjErVYiDjGXqU1kgcdXFbyU8e88h/MQE3ML7JrCOiAL6/xdTm8+v+0YQTmpOs+3hV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=lpiTiS7r;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F110606A336;
	Fri, 11 Dec 2026 12:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F110606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=lpiTiS7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=75mNpEzMrWYD/o6J2EyPetKVyPUa8oDa1mNDjbkvs84=; 
	b=lpiTiS7reF5uOc3u/ugsFLbndNgH7UMLXk/nzCAoXTb1A61qXxH60yx1HtSHXV9K1Ntub+SFLY2
	SOhD7e3enLgc3FYjxDAR/STCrU/KKpH7cAXWw212zLw9tMA84mo+EdIazUvdN7tvDx+KLNRziGwEi
	p9el+R0UJs6wfbwxe+Kfu3tceO3huvG1a1WWWqt8tK8q13NNvPSy3dWkCXO9FWTwKzBJgZ7KIZiir
	SkIrvx2jtHA/PAJQwMPXe2xSEpoZNMKBJo5ClIfOjnGUf6RERZCzNj+g1sgzmZfqXK9vTXc0K7R+w
	7ocyjOAkVN/P18MwgZ956L+dTKB/trsbb5rQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzZU-000000082ks-0IZf;
	Fri, 11 Dec 2026 20:17:57 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:17:56 +0800
Date: Fri, 11 Dec 2026 20:17:56 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Dan Carpenter <dan@pereq.eu>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/5] pkcs7: Fix some certificate handling bugs
Message-ID: <axvp9LpeiFT_j-JZ@gondor.apana.org.au>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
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
In-Reply-To: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>

On Tue, Dec 01, 2026 at 11:22:26AM +0300, Dan Carpenter wrote:
> These bugs were found through our formal analysis work at Pereq.
> I tested these my loading signed modules.
> 
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
> Dan Carpenter (5):
>       pkcs7: Don't trust a blacklisted certificate
>       certs: Fix error checking in is_key_on_revocation_list()
>       pkcs7: Clear the ->verified flag before checking trust
>       pkcs7: Reset the signer identifier fields and check them
>       pkcs7: Fix support for subjectKeyIdentifier signers
> 
>  certs/blacklist.c                     |  2 ++
>  crypto/asymmetric_keys/pkcs7_parser.c | 14 ++++++++++++++
>  crypto/asymmetric_keys/pkcs7_trust.c  |  9 ++++++++-
>  crypto/asymmetric_keys/pkcs7_verify.c |  3 ++-
>  4 files changed, 26 insertions(+), 2 deletions(-)
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261201-pkcs7-22b85760f720
> 
> Best regards,
> --  
> Dan Carpenter <dan@pereq.eu>

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
