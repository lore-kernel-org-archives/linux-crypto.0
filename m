Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414497;
	b=SIsBNRH3IDm0khw27WoUWE+oKtwyV2VekUEg9Ac8nZHkhiZEL3WDeoVVwQveM7H+T46c
	 g7Un+YGPDTXfMHSyxWc4VkErRpSFwsLVJPKPreEtB4wpKDIzQgZ9ik0CWzvGUZ7AzSbUY
	 nVSIr6iN5WbY/xpwo3F5EM1BY2rPIXzfM5ST3azJFGZLXO8w+UaY+qUfPw4/RJSycV0I0
	 fOGzYdseqEWvg++nwqicnpZtcS3teYFVAewJgs7ZkXY3x/KkCijz1SLLBkhUTxC5jjNIq
	 cQLZKcgNpQE4WL9SO6+DrCqR6KC5d5eqBF7H3RP+PMOYrAldBWlJlq493dizH/N0rQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414497;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=R7TTYcumXLkFvSbPBZvnVs0CbDQacjtqmlyc9BXIs1E=;
	b=Ivp/qcwmbryxCj7dAfqBRYLohcljSxoIrEUbNcxNyB2zsfjiUCI7BTd9+nceOBF40I6p
	 zfxLHT7dSI7JvhlkE/w1ybHe8d4HZ5L292G5fymGrSq6NBXtqvBDxAZIqbslR+gWEanAW
	 wtEXH6u6DV6BZuw25u483zxHJW+HSt3HoS6MBZ2tRyYgsLg1Ar7kLrtIPZpsa/z73/K0B
	 1hgx4Ue252UB0oRinqAM/wIRsm0cr9VX0exe/AgCWbyD7pzrlHUptEaOreICt5APAeKQg
	 7UE8m1J5+FMLaqVrjgy/IITrdZqCebFMhFzLxSYgMsyEJXzbuYlWYvlcxgOAhHrDxYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5A7606A31F;
	Wed, 16 Dec 2026 09:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id ED4F510DDC;
	Wed, 16 Dec 2026 10:48:06 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id D43CB603E03F; Wed, 16 Dec 2026 10:48:06 +0100 (CET)
Date: Wed, 16 Dec 2026 10:48:06 +0100
From: Lukas Wunner <lukas@wunner.de>
To: =?iso-8859-1?Q?=D8rjan_K=2E?= Albriktsen <orjan.albriktsen@gmail.com>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	dhowells@redhat.com, ignat@linux.win
Subject: Re: [BUG] X.509: Subject Key Identifier parsing assumes short-form
 DER length
Message-ID: <ayJeVmuwQG-tTAuy@wunner.de>
References: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>
 <ayEVwgQM3XPN3Sjg@wunner.de>
 <CABz-JeGvsrr6Xc8jopGY7Y9SZMxOLCyEGV8_4em0fY=_BHt6DA@mail.gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABz-JeGvsrr6Xc8jopGY7Y9SZMxOLCyEGV8_4em0fY=_BHt6DA@mail.gmail.com>

On Wed, Dec 16, 2026 at 10:31:37AM +0100, Ørjan K. Albriktsen wrote:
> Before testing, I noticed the following line in asn1_decode_length():
> 
>     memcpy(&longform + sizeof(longform) - *llen, data + 2, *llen);
> 
> Since longform is a u32, would the pointer arithmetic here operate in
> units of sizeof(u32) rather than bytes?

You're absolutely right, this should rather be:

	memcpy((u8 *)&longform + sizeof(longform) - *llen, data + 2, *llen);

Thanks,

Lukas
