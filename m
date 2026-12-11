Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991518;
	b=NV8CLUY9KMXSTuLgIaS+CQuRgo9dZLw0eh2mJcRdWWkmSvF/pj82Vtzk6S3QmL1Eh1iJ
	 eH8I2RtpHs704uO4OzkwsABfmfP4d5xQz3P2uxHHmB5l7BaBChCz4jXMui7YwNwDba25q
	 9oqmjMTF2x6rDSp3f0LvNSInJ6MdGRmbqmJDRuBKPK1u5W0rg7nx+0OV3+6ZDWgW9X1Bi
	 rM4gXp/axSHwMXUkP1fyOMEUAmGwmoOxt+cDKyDC/Cmkvny0/aAYdccpmLi8ViAWNVoQA
	 I6yFV1mAlFsQR12iPPVmt99sFhtHCeSfVsy+0k7YBIO8tEYl61GXSeztI8QkVl2LaZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991518;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oFbB4mXp9Is3ug0xvJFRNPlpjKz3jvN/oj+h5jtqjbk=;
	b=diCLWWC3sTDzMs1v3foIO5mykZLSMNseTY+YEDUBlcUFjex//04n7/KpUFhUx8JS09+i
	 gXdouFIbwp18NevifyGKzPz4SEMM2YwFY5X2PZPlSTA1jKAM6CGJHEvG4heWyaUD72G2/
	 +oX/266S6FS4hOwkzR/mMv1gqPKPT6vfghew6CYXUANt368FGlME6S3CoyxvwPQpmgDNv
	 ii0AoSaeZQOr10RggRBmql3ZsCSz9vbsWBbchoqkv+L/wSQWrMst44B/OZ10MwavXNVLB
	 l8/4fAjGZRljI3YengBNdSbrf118NaII6EXCbONKxnOnt8wW/4JD0tZeFtE7bCaW+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=WAMFSS0z;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE30606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=WAMFSS0z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=oFbB4mXp9Is3ug0xvJFRNPlpjKz3jvN/oj+h5jtqjbk=; 
	b=WAMFSS0zyT9yl012p7peSoFJYiAY5ngZH6Msqs1+RXYyuHYt2sTEwBKnbPJKE/h+lm6gJDVTdrO
	xyVG8XlvS2EiY4/ti+tyxSnO97BloqGLSRQdKPPXLS9ypr+HdC3gWFxOgZ/TVgbYIwvuDK612E8kX
	9HKwwxiBIdZWMeDPilzd8dFRTlFVhX2YuFAvnGO11mdXkFcKElduVoxj120Qp0WInRRpvD4uNj8E8
	QBliggaLmQt/OP/nHTKebM/CxSGuOMzuY3OZy18oY8H2L64lnF8yOZJL1T7SiIuotVZjhLYmxLqeG
	yii7HYXr+ZwFC28BedcQm3OmP6sCMnZzZZ7Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbza3-000000082lI-02Oa;
	Fri, 11 Dec 2026 20:18:32 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:18:31 +0800
Date: Fri, 11 Dec 2026 20:18:31 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Thorsten Blum <blum@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: atmel-ecc - use guards to release i2c_list_lock
Message-ID: <axvqF1Acj1FRSf-I@gondor.apana.org.au>
References: <20261201112137.1550383-2-blum@kernel.org>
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
In-Reply-To: <20261201112137.1550383-2-blum@kernel.org>

On Tue, Dec 01, 2026 at 12:21:38PM +0100, Thorsten Blum wrote:
> Use guard(spinlock) and scoped guards to release i2c_list_lock
> automatically.
> 
> No functional change.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
>  drivers/crypto/atmel-ecc.c | 25 +++++++++----------------
>  1 file changed, 9 insertions(+), 16 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
