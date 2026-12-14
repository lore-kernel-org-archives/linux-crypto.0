Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218703;
	b=YSjC388WWBMo2dSle0G9eBBNfbPcLsu1U0k9AqXgAl1dOuozmzCrDi44PB0GZC1DVQUm
	 VP4YbEgvntGH/rIYZeP+gmrDr0+QkvkTA+ge6HDYDXgmmdxzKj8UlJMNDncEqVTEGy1th
	 TKhgIo0ikOSrlYKZ2byiabZKzkKbTNTmboxElU0xBTtEqgJaEGERQMB+Jsx/yqyStWVxe
	 MHP4jWVsgjiW3tPb80PBeskOD9dcNldJN8HUUDyP5/jCi8JcWVvHBcVMLjKpYl6nH7RzP
	 HXBkvVW8dNbkuJWGFSULSjU/Bjs+G3TzDX5paUYQ+93pQxuJyOJ15GIDJRmwD/RtfOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218703;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nb6cJ4F6DDhcuY5o1TjaUQVingh51ey3OK1rHoqGmJc=;
	b=vt54ZLjTv81p7OG7iowzs+tJJaDJSYS26ia21KfFTEm0E5/ycBVXY7LWSFFGGxGsI0IQ
	 UVoZycN+bMEn+BFSxFDEU96wLVhoLF1h/yoOoodTLPSWx5MEWi6EDlGf7EqK5zigwm+EW
	 zOqQr8HFMpdeeMK3a6l+lRcnRqQoNayPrhojjkEbgL7vCcWDem/BzLuwyFKuSDRnYrWrK
	 Z4DRdHyLdtUCEgAV5hr2ehQzMatoXlCioCaiCgKpALIRsmgOFybyFdK1WhZTOvT4YdIhV
	 xt5uH0ANsqR4xVZuLFAJYui25oAqg9hndgwE+qvMCv88GOSQA32Xk0ADyBPrV2A8xvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKKjRCQU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B093606A31D;
	Mon, 14 Dec 2026 03:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKKjRCQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0091F01563;
	Mon, 14 Dec 2026 03:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218702;
	bh=nb6cJ4F6DDhcuY5o1TjaUQVingh51ey3OK1rHoqGmJc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TKKjRCQU7nc80GRcmPzahM5++tLL1mnoy1GIAf3wDS6ekPMT8Bseh7az8dakjWBVP
	 /q4wdgiqB0hzWAv2i7Ygycfjfh1xLmn7Y8xzuxLeKxJzGPc6RuffaVpolhInowMmbj
	 gtoIo5CrDx7/7CTqhVlD6qfvqV+hX319rhviycV341+Yva33rZU1UcSSu7kv4oSDsx
	 /QjAndmlCtF1I7Cvs7bL1P2GyH2kKs/GasQORBMTNArTGXvRx4Ts7fkeFcoKd5mrP0
	 cRs5n+Nx3c9cG7kgKO/hrHj/R0dBDmUbuugvZ4KZJ04rdBeoGJEPnxU2epe8d6e1pA
	 pFAwmS+8Wscmw==
Date: Sun, 13 Dec 2026 19:25:00 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Lukas Wunner <lukas@wunner.de>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <20261214032500.GA2112@sol>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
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
In-Reply-To: <ax5wT1ZmN5pjNR4C@wunner.de>

On Sun, Dec 13, 2026 at 11:15:43AM +0100, Lukas Wunner wrote:
> On Sun, Dec 13, 2026 at 01:26:52AM +0200, Jarkko Sakkinen wrote:
> > +++ b/crypto/asymmetric_keys/Kconfig
> > @@ -10,11 +10,28 @@ menuconfig ASYMMETRIC_KEY_TYPE
> > 
> >  if ASYMMETRIC_KEY_TYPE
> > 
> > +config ASYMMETRIC_KEY_PKEY
> > +	bool "Asymmetric key operations via keyctl()"
> > +	select KEYCTL_PKEY
> > +	help
> > +	  Allow unprivileged processes to query asymmetric keys and use them
> > +	  to encrypt, decrypt, sign and verify data through keyctl().
> > +
> > +	  Private-key operations are supported only with RSA and are not
> > +	  hardened against timing attacks. This interface is not suitable
> > +	  for security-critical use.
> > +
> > +	  Say Y if you use the iwd wireless daemon. In-kernel signature
> > +	  verification, such as module and kexec signature verification,
> > +	  does not require this option.
> > +
> > +	  If unsure, say N.
> > +
> 
> This feels backwards.  I suggest exposing KEYCTL_PKEY in the menu so that
> users can select that if they have a need for the keyctl API.  Then have
> KEYCTL_PKEY select or depend on ASYMMETRIC_PUBLIC_KEY_SUBTYPE.
> 
> >  Config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
> >  	tristate "Asymmetric public-key crypto algorithm subtype"
> >  	select MPILIB
> >  	select CRYPTO_HASH_INFO
> > -	select CRYPTO_AKCIPHER
> > +	select CRYPTO_AKCIPHER if ASYMMETRIC_KEY_PKEY
> >  	select CRYPTO_SIG
> >  	select CRYPTO_HASH
> >  	help
> 
> This would also become clearer if written as:
> 
> 	select CRYPTO_AKCIPHER if KEYCTL_PKEY
> 
> ... because it makes it obvious that encrypt/decrypt operations are
> currently only needed by the keyctl API, whereas any in-kernel usage
> is constrained to sign/verify operations.

It's not backwards.  KEYCTL_PKEY has two different providers:
ASYMMETRIC_KEY_PKEY and TURRIS_SIGNING_KEY.

TURRIS_SIGNING_KEY is a separate key type that doesn't use
ASYMMETRIC_KEY_TYPE or ASYMMETRIC_PUBLIC_KEY_SUBTYPE.  So, KEYCTL_PKEY
can't depend on or select ASYMMETRIC_PUBLIC_KEY_SUBTYPE.

Also, enabling TURRIS_SIGNING_KEY shouldn't silently enable asymmetric
keyctl() operations or CRYPTO_AKCIPHER.

Having a hidden KEYCTL_PKEY symbol selected by each provider, as this
patch does, is the right design here.

- Eric
