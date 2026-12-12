Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115833;
	b=pHLJ9KQXmi0eWR7BUnnelEf54VkRKN+gTlZOD8E78yr8HCbF7mYRyvbpPsFe2oQlrxNs
	 c+V7SQO+e/0x4SOttC6nsbtFJlNcQcy6ZGBMFeMqWUU9oOYptC6fo1tozw+KJV2b/4M9G
	 GjHMqzKpoNCAY6rwSzxftfLtTOjNzcIBUwZSlpRiLI/kXBMzStLzQ4y6InPOcjzMVex3S
	 4Guy5lFFUR9bS8pECMHkEWt1o+igYohyEds11YW1I8S7euQyiRyiNh1k/X7xpTLZtOqwZ
	 69kvz7WredDCht5gyX45R8B7I1jzZihKsCQ2WzUZfrvKZWQWhgR/KW7lEshlcyry0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115833;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LNHyeI4qlhDKlIqpSa72DoCGDBDGxAGD1kQYiT6VsAo=;
	b=slnyBElrVybRYXS435kDyiiYAlcaCUpHjMxHCgE8CObMwJcV0Q8qK/6LuvVU6xonHRW5
	 MZRpdQUkfNjB87C6VtnBYezZeoqa7Ep/x9dzCcShEEnNRndjCRM5VUmPFi5YsSGxf2vZU
	 ePkQIpRPYh5TNT4Cwew0T1KnTXsqWksnVcwefpznnyovJR4SbhUjQc38l41JOoVVaLHLP
	 jD/ojrMZU9LgooB9eiXtIEgyJAlEgUYdXwoenJqLGCIPYlDctGYXX1O4nvXC5s0CGG+29
	 Fi4disgQDNpyTNT6onBxB4RiYwINpZiDa6xNKQ3U2J3LvNufaXTWOELO5j3Jwdg0/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxfPU6bG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98425606A31A;
	Sat, 12 Dec 2026 22:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxfPU6bG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F791F00936;
	Sat, 12 Dec 2026 22:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115832;
	bh=LNHyeI4qlhDKlIqpSa72DoCGDBDGxAGD1kQYiT6VsAo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DxfPU6bGBZh+TRPB6nLXl+gV5q5BELEm7EWqA4HEtAhLaAxFn9IYDLc89zH9ftlpW
	 mxRQHp//oVQzNJA63R8848/CRwIEU8KWzUUonsn0vMk5VUs4u0Z2iyakKN0BWbe0fw
	 5g0dzm12SPqStYDgJj+UQhyxRa/PjFI8888uS+Hf+RgEBP4M27BrYaVd5ahBxeAM8i
	 JR8XrBoLFj1J0K8bogGElUZdUuLyj6xYnOGWFUI3G9hwdvPlV4M75Tav+aBRRBDwzn
	 NlypZrx9MUgMcelodcrULQLgpkfoeK0iiis+OIGHm4JQRm9XWxyrpdSmeon6sSgd4y
	 Kdp41vu9Zlc6Q==
Date: Sat, 12 Dec 2026 14:50:30 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH v2] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <20261212225030.GB114276@quark>
References: <20261212212049.3904104-1-jarkko@kernel.org>
 <20261212215219.GA114276@quark>
 <ax3MfYmXLnaEORpU@kernel.org>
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
In-Reply-To: <ax3MfYmXLnaEORpU@kernel.org>

On Sun, Dec 13, 2026 at 12:36:45AM +0200, Jarkko Sakkinen wrote:
> > Thanks.  The commit message still doesn't quite match the patch:
> > 
> > - The option is CONFIG_ASYMMETRIC_KEY_TYPE, not CONFIG_ASYMMETRIC_KEY.
> > 
> > - The dependency is the other way around: CONFIG_ASYMMETRIC_KEY_PKEY
> >   depends on CONFIG_ASYMMETRIC_KEY_TYPE.
> > 
> > - CONFIG_KEY_PKEY doesn't exist; the new option is CONFIG_KEYCTL_PKEY.
> > 
> > - The Turris drivers don't depend on CONFIG_KEYCTL_PKEY.  Rather,
> >   TURRIS_SIGNING_KEY selects it and no longer depends on
> >   CONFIG_ASYMMETRIC_KEY_TYPE.
> > 
> > It would also be worthwhile to state explicitly that this is useful
> > because many kernels need in-kernel signature verification functionality
> > but do not need the unprivileged KEYCTL_PKEY_* UAPIs.
> 
> s/many/most/ ?

I would go with "many" rather than try to claim "most", as it depends on
what is being considered.  The major general-purpose Linux distros use
wpa_supplicant by default, but they still support iwd as an alternative.
So unfortunately they will need to turn the option on for now, to serve
the minority of their users that choose iwd.  Most Linux kernels built
for other purposes can keep it off, of course, and it definitely should
be off by default and require explicit opt-in due to its consequences.

- Eric
